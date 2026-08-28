# Pipeline README

Notes on how our Azure DevOps pipeline (demo_pipeline_1.yml) actually works. Wrote this up after going through the whole file line by line because I kept forgetting how the DEV/QA/PROD flow ties together. Hopefully saves the next person some time.

Short version: it builds the API (.NET) and the Angular UI, only rebuilds what actually changed, pushes to DEV automatically, and needs someone to click approve before it goes to QA or PROD.

## When does it actually run

Three ways:

- Someone pushes to `master`, `develop`, or a `hotfix/*` branch — normal, happens automatically.
- Every 4 hours on a cron (midnight, 4, 8, 12, 4pm, 8pm) it grabs latest `develop` and pushes to DEV. This is just there so DEV doesn't go stale if nobody's pushed in a while.
- Someone runs it manually from the Azure DevOps UI.

Uses the `infdevopspool` agent pool. Nothing fancy there.

## Manual run parameters

If you're kicking this off by hand you'll see:

- **sourceTag** – the tag to build, like `prod-1.0.130` or `qa-1.0.78`. This is required, you can't run it manually without one. Reason being we don't want manual deploys coming from some random commit nobody can trace later.
- **buildAPI / buildUI** – checkboxes, tick what you want built.
- **deployToDEV / deployToQA / deployToPROD** – checkboxes for where it goes after building.

If you leave sourceTag blank and try to run manually, it just fails immediately with a message telling you to add one. This is on purpose, not a bug.

## Variables at the top

Nothing too exciting here, just the usual stuff:

- azureServiceConnection – service connection name for Azure
- buildConfiguration – Release
- dotnetVersion – 8.0.x
- apiProject – path to the API csproj
- nodeVersion – 22.12.x
- angularProject – path to the Angular app
- apiArtifactName / uiArtifactName – names the build artifacts get published under

Each environment also has its own variable group (DEV-VG, QA-VG, PROD-VG) that isn't in this file at all — that stuff lives in the Library in Azure DevOps, holds things like app service names and API URLs per environment.

## Overall flow

```mermaid
flowchart LR
    A[ResolveBuildVersion] --> B[DetectChanges]
    B --> C[DebugCheck]
    C --> D[Build_API]
    C --> E[Build_UI]
    C --> F[Build_UI_Rebundle]
    D --> G[Deploy_API_DEV]
    E --> H[Deploy_UI_DEV]
    F --> H
    G --> I[Deploy_API_QA]
    H --> J[Deploy_UI_QA]
    I --> K[QA_ReleaseTag]
    J --> K
    K --> L[Deploy_API_PROD]
    K --> M[Deploy_UI_PROD]
    L --> N[PROD_ReleaseTag]
    M --> N
```

DEV happens automatically, no one needs to click anything. QA and PROD both wait for someone to approve before they go.

## How version numbers get decided

```mermaid
flowchart TD
    A[Run starts] --> B{Was a tag given?}
    B -- Yes --> C[Strip qa-/prod-/v prefix from tag]
    C --> D{Looks like MAJOR.MINOR.PATCH?}
    D -- No --> E[Fail with error]
    D -- Yes --> F[Use that as the version]
    B -- No --> G{Manual run?}
    G -- Yes --> H[Fail - manual runs need a tag]
    G -- No --> I[Read buildVersion from Library]
    I --> J[Bump patch number by 1]
    J --> K[Save new version back to Library]
```

## Going through the stages

**ResolveBuildVersion** — works out the version number first. Tag given → pull the version straight from it. No tag → read the last version from the Library, bump the patch by one, save it back. See the diagram above.

**DetectChanges** — checks if the API changed, the UI changed, or both, so we skip rebuilding stuff that's untouched. Manual runs just use whatever checkboxes you ticked. Scheduled runs and hotfix branches always build both, no questions asked. Everything else diffs the current commit against the last one and looks at which folders changed.

**DebugCheck** — doesn't build or deploy anything. Just prints out what got resolved above (branch, tag, flags) so you've got somewhere to check first if a run does something odd.

**Build_API** — runs only if the API changed. Checks out the branch or tag, installs .NET 8, restores, builds, runs unit tests, publishes results and coverage, zips it up, publishes as an artifact.

**Build_UI** — same idea for Angular, only if the UI changed. Installs Node, `npm ci`, `npm run build --configuration production`, drops in a version.json, zips, publishes.

**Build_UI_Rebundle** — the clever one. Runs when the API changed but the UI didn't. Instead of rebuilding Angular for nothing, it finds the last UI artifact that got published, downloads it, swaps just the version.json inside, re-zips, republishes. Saves a few minutes every time the UI hasn't actually moved.

**Deploy_API_DEV / Deploy_UI_DEV** — auto deploy, no approval. Runs on develop/master/hotfix pushes, scheduled runs, or manual runs with deployToDEV ticked. Swaps in the real config values, deploys to the app service, drops a version.json so you can check what's live.

**Deploy_API_QA / Deploy_UI_QA** — same deploy steps, but needs approval on the QA environment. Runs on master/hotfix pushes or manual runs with deployToQA ticked. There's a Qualys security scan step here too, currently switched off.

**QA_ReleaseTag** — after QA deploy succeeds, tags the release, e.g. `qa-1.0.78`. Skipped if the run was already tag-based, and skips quietly if the tag already exists.

**Deploy_API_PROD / Deploy_UI_PROD** — same pattern, to PROD, behind PROD approval. Runs after a successful QA deploy, or manually with deployToPROD ticked.

**PROD_ReleaseTag** — tags whatever made it to PROD, e.g. `prod-1.0.130`, so there's always a record of what's live.

## Running it by hand

1. Open the pipeline, hit Run pipeline.
2. Fill in sourceTag with an actual tag name — check Repos > Tags if you're not sure of the exact one.
3. Tick buildAPI / buildUI depending on what you need.
4. Tick deployToDEV / deployToQA / deployToPROD depending on where it should go.
5. Run it. Bad or missing tag = fails fast with a clear message instead of dying halfway through a build.

## Stuff to remember

- Version numbers bump themselves automatically on normal (non-tagged) runs. Don't try to set this by hand.
- Seeing the UI artifact just get re-zipped instead of rebuilt isn't broken, that's the rebundle stage doing its thing when only the API changed.
- Qualys scan in the QA UI deploy is currently off (enabled: false), it's not a mistake, someone just hasn't turned it back on.
- DEV has no approval gate — anything landing on develop/master/hotfix will hit DEV automatically, worst case within the 4hr schedule window.
- All the `xxxx` / `xxxxxx` bits are just placeholders swapped in for the real project name for this writeup.
