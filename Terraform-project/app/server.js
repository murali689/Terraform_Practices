const express = require("express");
const { DefaultAzureCredential } = require("@azure/identity");
const { SecretClient } = require("@azure/keyvault-secrets");

const app = express();

const port = process.env.PORT || 8080;

const credential = new DefaultAzureCredential();

async function getKeyVaultClient() {
    const vaultUri = process.env.KEY_VAULT_URI;

    if (!vaultUri) {
        throw new Error("KEY_VAULT_URI is not configured");
    }

    return new SecretClient(vaultUri, credential);
}

app.get("/", async (req, res) => {
    res.send(`
        <html>
            <head>
                <title>Secure Azure Application</title>
            </head>
            <body>
                <h1>Secure Azure Application</h1>
                <p>Application is running successfully.</p>
                <p>Authentication: Managed Identity</p>
                <p>Monitoring: Application Insights</p>
                <p>Secrets: Azure Key Vault</p>
                <p>Database authentication: Microsoft Entra ID</p>
            </body>
        </html>
    `);
});

app.get("/health", (req, res) => {
    res.json({
        status: "healthy"
    });
});

app.get("/keyvault-test", async (req, res) => {
    try {
        const client = await getKeyVaultClient();

        const secretName = "demo-secret";

        const secret = await client.getSecret(secretName);

        res.json({
            success: true,
            message: "Successfully accessed Key Vault using Managed Identity",
            secretExists: !!secret.value
        });
    } catch (error) {
        console.error(error);

        res.status(500).json({
            success: false,
            message: "Unable to access Key Vault",
            error: error.message
        });
    }
});

app.listen(port, () => {
    console.log(`Application listening on port ${port}`);
});