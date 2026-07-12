# Kubernetes Demo Project

This demo shows how to create a simple Express API service, containerize it with Docker, push the image to a registry, and deploy it to a local Kubernetes cluster using Minikube.

## Project Structure

```
kubernetes-demo/
├── index.js              # Simple Express API service
├── package.json          # Node.js dependencies and scripts
├── Dockerfile            # Builds a Docker image for the API
├── docker-compose.yaml   # Runs the API locally with Docker Compose
├── deploy.sh             # Shell script automating build, push, and deploy steps
├── kubectl.exe           # Bundled kubectl binary for Windows
├── Note.md               # Original notes (this README replaces it)
└── K8s/
    ├── deployment.yaml   # Kubernetes Deployment manifest
    └── service.yaml      # Kubernetes Service manifest
```

## Step-by-Step Guide

### 1. Develop the Express API (`index.js`)

The `index.js` file contains a minimal Express server that listens on port 3000 and responds with a JSON message.

### 2. Dockerize the Service

- **Dockerfile**: Defines how to build the Docker image (uses `node:18-alpine`, copies source, installs dependencies, exposes port 3000).
- **docker-compose.yaml**: Allows running the container locally for testing with `docker-compose up`.

### 3. Build and Push the Docker Image

The `deploy.sh` script automates:

- Building the Docker image with a tag (e.g., `yourusername/k8s-demo:latest`).
- Pushing the image to a container registry (e.g., Docker Hub).
- Applying the Kubernetes manifests to deploy the service.

### 4. Deploy to Minikube

Ensure Minikube is running (`minikube start`). Then run `deploy.sh` (or manually):

```bash
# Build image
docker build -t yourusername/k8s-demo:latest .

# Push to registry (requires login)
docker push yourusername/k8s-demo:latest

# Apply Kubernetes manifests
kubectl apply -f K8s/deployment.yaml
kubectl apply -f K8s/service.yaml
```

### 5. Verify the Deployment

Check that the service is running:

```bash
kubectl get deployments
kubectl get pods
kubectl get services
```

Get the service URL (if using NodePort or LoadBalancer) and test the endpoint:

```bash
minikube service k8s-demo-service --url
curl <URL_FROM_ABOVE>
```

### 6. One-Click Demo with `deploy.sh`

The `deploy.sh` script combines all steps (build, push, deploy) into a single command. Update the script with your Docker Hub username before running.

```bash
chmod +x deploy.sh
./deploy.sh
```

## Prerequisites

- Node.js and npm (for local development)
- Docker
- kubectl (bundled in this repo as `kubectl.exe` for Windows)
- Minikube (for Kubernetes cluster)

## Notes

- Replace `yourusername` in `deploy.sh` and image tags with your actual Docker Hub username.
- Ensure you are logged into Docker Hub: `docker login`.
- The Express API runs on port 3000 inside the container; the service exposes it via NodePort on the cluster.

## Cleanup

To remove the deployment from Minikube:

```bash
kubectl delete -f K8s/service.yaml
kubectl delete -f K8s/deployment.yaml
```

---

_This README replaces the original Note.md and provides a clear guide to the demo workflow._
