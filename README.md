# DevOps Portfolio — Docker & Kubernetes Deployment

Personal portfolio website for **Rachapudi Nithin Chowdary**, containerized with **Docker (Nginx Alpine)** and deployed on **Oracle Cloud Infrastructure (OCI)** using **Kubernetes (`k3s`)**.

## Stack
- **Frontend:** HTML5, CSS3, Vanilla JS
- **Web Server:** Nginx (Alpine)
- **Containerization:** Docker
- **Orchestration:** Kubernetes (`k3s`) with 2 replicas & NodePort service (`30080`)
- **Cloud:** Oracle Cloud Infrastructure (Ubuntu Linux VM)

## Files
- `index.html` — Portfolio website
- `Dockerfile` — Builds the lightweight Nginx Alpine container image
- `k8s-deployment.yaml` — Kubernetes Deployment (2 replicas) & Service (`NodePort 30080`)

## Quick Start (Docker)
```bash
docker build -t nithin-portfolio:v8 .
docker run -d --name my-portfolio -p 8080:80 nithin-portfolio:v8
```

## Quick Start (Kubernetes / k3s)
```bash
docker save nithin-portfolio:v8 | sudo k3s ctr images import -
sudo kubectl apply -f k8s-deployment.yaml
sudo kubectl get pods
```
Open `http://<VM_PUBLIC_IP>:30080` in your browser.
