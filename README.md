<div align="center">

# Rachapudi Nithin Chowdary — DevOps Portfolio

**Live Site:** **[https://nithin.website](https://nithin.website)**

[![Live Demo](https://img.shields.io/badge/Live-nithin.website-2563eb?style=for-the-badge&logo=googlechrome&logoColor=white)](https://nithin.website)
[![Docker](https://img.shields.io/badge/Docker-Nginx%20Alpine-2496ED?style=for-the-badge&logo=docker&logoColor=white)](./Dockerfile)
[![Kubernetes](https://img.shields.io/badge/Kubernetes-k3s-326CE5?style=for-the-badge&logo=kubernetes&logoColor=white)](./k8s-deployment.yaml)
[![Oracle Cloud](https://img.shields.io/badge/Cloud-Oracle%20OCI-F80000?style=for-the-badge&logo=oracle&logoColor=white)](https://www.oracle.com/cloud/)
[![HTTPS](https://img.shields.io/badge/SSL%2FTLS-Let's%20Encrypt-16a34a?style=for-the-badge&logo=letsencrypt&logoColor=white)](https://nithin.website)

</div>

---

## Architecture Flow

```text
User Browser (HTTPS :443)
        │
        ▼
  GoDaddy DNS (nithin.website -> A Record)
        │
        ▼
  Nginx Reverse Proxy + SSL/TLS (Certbot)
        │
        ▼
  Docker Container (nginx:alpine on :8080)
        │
        ▼
  Oracle Cloud (OCI) — Ubuntu Linux VM
```

## Tech Stack
| Layer | Tools Used |
| :--- | :--- |
| **Frontend** | HTML5, CSS3, Vanilla JS (Light Editorial UI) |
| **Containerization** | Docker (`nginx:alpine`) |
| **Orchestration** | Kubernetes (`k3s`) — 2 replicas, NodePort `30080` |
| **Reverse Proxy & SSL** | Nginx, Let's Encrypt (Certbot HTTPS) |
| **DNS & Cloud** | GoDaddy DNS, Oracle Cloud Infrastructure (Ubuntu VM) |
| **Version Control** | Git & GitHub |

## Repository Structure
```text
.
├── index.html             # Portfolio landing page
├── Dockerfile             # Lightweight Nginx Alpine image definition
├── k8s-deployment.yaml    # Kubernetes Deployment (2 replicas) & NodePort Service
├── .gitignore             # Excludes private keys & local secrets
└── README.md              # Project documentation
```

## Run Locally with Docker
```bash
docker build -t nithin-portfolio .
docker run -d --name my-portfolio -p 8080:80 nithin-portfolio
```
Open `http://localhost:8080`.

## Deploy on Kubernetes (`k3s`)
```bash
docker save nithin-portfolio:v8 | sudo k3s ctr images import -
sudo kubectl apply -f k8s-deployment.yaml
sudo kubectl get pods
```
Open `http://<VM_PUBLIC_IP>:30080`.

## Connect
- **Portfolio:** [https://nithin.website](https://nithin.website)
- **LinkedIn:** [linkedin.com/in/nithin-chowdary-rachapudi-3131551bb](https://linkedin.com/in/nithin-chowdary-rachapudi-3131551bb)
- **Email:** nithinrachapudi08@gmail.com
