# Azure AKS Private Application Deployment

## 📌 Project Overview

This project demonstrates the deployment of a containerized application on **Azure Kubernetes Service (AKS)** with **Azure Container Registry (ACR)** and a **private Azure PostgreSQL Flexible Server**.

The application is deployed as Kubernetes workloads and communicates with the PostgreSQL database through private networking. Kubernetes Services are used to expose the application, while Azure networking components provide controlled access to the application.

The project also includes Kubernetes Secrets for securely managing database configuration and troubleshooting of Kubernetes workloads.

---

## 🏗️ Architecture

```text
                         Internet
                            |
                            |
                    Public IP Address
                            |
                            v
                +-----------------------+
                | Azure Application     |
                | Gateway               |
                +-----------------------+
                            |
                            v
                +-----------------------+
                | Kubernetes Service    |
                | LoadBalancer          |
                +-----------------------+
                            |
                            v
              +---------------------------+
              | Azure Kubernetes Service |
              |          AKS             |
              |                           |
              |  +---------------------+  |
              |  | Deployment          |  |
              |  | aks-db-app          |  |
              |  +---------------------+  |
              |           |               |
              |      +----+----+          |
              |      |         |          |
              |      v         v          |
              |    Pod       Pod          |
              |                           |
              +---------------------------+
                            |
                            |
                     Private Network
                            |
                            v
                +-----------------------+
                | Azure PostgreSQL      |
                | Flexible Server       |
                |                       |
                | Database: appdb       |
                +-----------------------+
```

---

## ☁️ Azure Resources

The project uses the following Azure resources:

| Resource                   | Name                      |
| -------------------------- | ------------------------- |
| Resource Group             | `aks-private-demo-rg`     |
| AKS Cluster                | `aks-private-cluster`     |
| Azure Container Registry   | `muraliaksacr2026`        |
| PostgreSQL Server          | `muraliaksdbprivate2026`  |
| PostgreSQL Database        | `appdb`                   |
| Virtual Network            | `aks-private-vnet`        |
| AKS Subnet                 | `aks-subnet`              |
| Application Gateway Subnet | `appgw-subnet`            |
| Private Endpoint Subnet    | `private-endpoint-subnet` |
| PostgreSQL Subnet          | `postgres-subnet`         |
| Application Gateway        | `aks-app-gateway`         |

---

## 🛠️ Technologies Used

* Azure Kubernetes Service (AKS)
* Azure Container Registry (ACR)
* Azure PostgreSQL Flexible Server
* Azure Virtual Network
* Azure Application Gateway
* Kubernetes
* Docker
* Python
* Flask
* PostgreSQL
* Azure CLI
* kubectl
* Git / GitHub

---

## 📁 Project Structure

```text
aks-db-app/
│
├── app.py
├── Dockerfile
├── requirements.txt
├── app-deployment.yaml
└── README.md
```

### File Description

**app.py**

Contains the application code and API logic.

**Dockerfile**

Contains instructions for creating the Docker container image.

**requirements.txt**

Contains the Python dependencies required by the application.

**app-deployment.yaml**

Contains the Kubernetes Deployment and Service configuration.

**README.md**

Contains project documentation and deployment instructions.

---

# 🚀 Deployment Process

## 1. Create Azure Resource Group

```bash
az group create \
  --name aks-private-demo-rg \
  --location centralindia
```

---

## 2. Create Azure Container Registry

```bash
az acr create \
  --resource-group aks-private-demo-rg \
  --name muraliaksacr2026 \
  --sku Basic
```

---

## 3. Build Docker Image

From the application directory:

```bash
docker build -t aks-db-app:v1 .
```

---

## 4. Login to Azure Container Registry

```bash
az acr login --name muraliaksacr2026
```

---

## 5. Tag Docker Image

```bash
docker tag aks-db-app:v1 muraliaksacr2026.azurecr.io/aks-db-app:v1
```

---

## 6. Push Image to ACR

```bash
docker push muraliaksacr2026.azurecr.io/aks-db-app:v1
```

The image is then available in Azure Container Registry.

---

# ☸️ AKS Deployment

## 7. Connect to AKS

```bash
az aks get-credentials \
  --resource-group aks-private-demo-rg \
  --name aks-private-cluster \
  --overwrite-existing
```

Verify the connection:

```bash
kubectl get nodes
```

Example:

```text
NAME                                      STATUS   ROLES
aks-nodepool1-12275158-vmss000000        Ready    <none>
```

---

## 8. Verify Kubernetes Cluster

```bash
kubectl get nodes
```

```bash
kubectl get pods
```

```bash
kubectl get deployments
```

```bash
kubectl get services
```

---

# 🔐 PostgreSQL Configuration

The application uses **Azure PostgreSQL Flexible Server** as the external database.

Database:

```text
Database: appdb
Server: muraliaksdbprivate2026
```

The PostgreSQL server is configured for private networking.

---

# 🔑 Kubernetes Secret

Database configuration is stored using a Kubernetes Secret instead of directly placing sensitive values inside the Deployment.

Secret:

```text
postgres-secret
```

The Secret contains:

```text
DB_HOST
DB_NAME
DB_USER
DB_PASSWORD
```

Check the Secret without displaying its values:

```bash
kubectl get secret postgres-secret
```

```bash
kubectl describe secret postgres-secret
```

The application Deployment retrieves these values using `secretKeyRef`.

---

# 📦 Kubernetes Deployment

The application is deployed using:

```text
Deployment: aks-db-app
```

The Deployment manages multiple application Pods.

Check the Deployment:

```bash
kubectl get deployment aks-db-app
```

Check detailed information:

```bash
kubectl describe deployment aks-db-app
```

Check Pods:

```bash
kubectl get pods
```

Expected state:

```text
READY   STATUS
1/1     Running
1/1     Running
```

---

# 🌐 Kubernetes Service

The application is exposed using a Kubernetes Service:

```text
aks-db-app-service
```

Check the Service:

```bash
kubectl get service aks-db-app-service
```

Check detailed configuration:

```bash
kubectl describe service aks-db-app-service
```

The Service routes incoming traffic to the application Pods using Kubernetes labels and selectors.

---

# 🔍 Application Verification

Check application Pods:

```bash
kubectl get pods -o wide
```

Check application logs:

```bash
kubectl logs deployment/aks-db-app
```

Check Deployment status:

```bash
kubectl rollout status deployment/aks-db-app
```

Verify Service endpoints:

```bash
kubectl get endpoints aks-db-app-service
```

---

# 🐛 Kubernetes Troubleshooting

During the project, Kubernetes troubleshooting commands were used to identify and resolve application and networking issues.

### Check Pods

```bash
kubectl get pods
```

### Check Pod Details

```bash
kubectl describe pod <pod-name>
```

### Check Application Logs

```bash
kubectl logs <pod-name>
```

### Check Previous Container Logs

```bash
kubectl logs <pod-name> --previous
```

### Check Services

```bash
kubectl get svc
```

### Check Service Details

```bash
kubectl describe svc aks-db-app-service
```

### Check Deployment

```bash
kubectl get deployment
```

### Check Deployment Rollout

```bash
kubectl rollout status deployment/aks-db-app
```

### Check ReplicaSets

```bash
kubectl get replicasets
```

---

#

# 🔄 Kubernetes Rolling Updates

The application can be updated by changing the container image version.

Example:

```text
aks-db-app:v1
```

After updating the Deployment:

```bash
kubectl apply -f app-deployment.yaml
```

Check rollout:

```bash
kubectl rollout status deployment/aks-db-app
```

Check rollout history:

```bash
kubectl rollout history deployment/aks-db-app
```

If required, rollback:

```bash
kubectl rollout undo deployment/aks-db-app
```

---

# 🔒 Security

The project follows several security practices:

* Database access is configured through private networking.
* Database credentials are stored using Kubernetes Secrets.
* Container images are stored in Azure Container Registry.
* Application and database communication is controlled through Azure networking.
* Sensitive passwords are not stored directly in application code or YAML files.

---

# 📊 Kubernetes Resources

Main Kubernetes resources used in this project:

```text
Deployment
    |
    +-- ReplicaSet
          |
          +-- Pod
          |
          +-- Pod

Service
    |
    +-- Routes traffic to Pods

Secret
    |
    +-- Database configuration
```

---

# 🎯 Project Objectives

The main objectives of this project are:

1. Containerize the application using Docker.
2. Store the Docker image in Azure Container Registry.
3. Deploy the application on Azure Kubernetes Service.
4. Configure Kubernetes Deployment and Services.
5. Configure PostgreSQL outside the Kubernetes cluster.
6. Establish private database connectivity.
7. Secure database credentials using Kubernetes Secrets.
8. Configure application networking.
9. Implement controlled external access using Azure networking.
10. Troubleshoot and validate Kubernetes workloads.

---

# ✅ Project Outcome

Successfully deployed a containerized application on **Azure Kubernetes Service** with an external **Azure PostgreSQL Flexible Server**.

The project demonstrates practical experience with:

* Docker containerization
* Azure Container Registry
* AKS
* Kubernetes Deployments
* Kubernetes Pods
* Kubernetes Services
* Kubernetes Secrets
* PostgreSQL connectivity
* Azure networking
* Application Gateway
* Kubernetes troubleshooting
* Application health verification

---

# 👨‍💻 Author

**Murali Chittiboina**

DevOps & Cloud Engineer


