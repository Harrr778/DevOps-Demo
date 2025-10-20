# DevOps Demo Project

## Description
A simple Python Flask API containerized with Docker and deployed to Kubernetes (Minikube).  
This project demonstrates DevOps skills: Docker, Kubernetes, CI/CD with GitHub Actions, and Infrastructure as Code (Terraform).

## Features
- `/` — returns JSON with a greeting message and container hostname.
- Docker image is built and pushed to Docker Hub.
- Kubernetes Deployment and Service manage the application.
- CI/CD workflow automatically builds and deploys the pod on GitHub push.

## Local Setup

# Build Docker image
docker build -t devops-demo .

# Run container
docker run -p 8080:8080 devops-demo

# Access in browser: http://localhost:8080

#Kubernetes Deployment (Minikube)

kubectl apply -f k8s/deployment.yaml
kubectl apply -f k8s/service.yaml

# Open service in browser
minikube service devops-demo-service

# CI/CD (GitHub Actions)

* ci.yml — builds Docker image and pushes to Docker Hub.

* ci-cd.yml — builds Docker image, pushes to Docker Hub, and deploys to Kubernetes.

# Terraform (AWS)

The project includes a simple Terraform example to deploy infrastructure on AWS (creates an S3 bucket).

terraform init
terraform apply
Note: Actual AWS deployment has not been tested; this is for demonstration purposes only.

# Docker Hub

Docker image is available at: <your-dockerhub-username>/devops-demo:latest

# Project Structure

devops-demo/
├─ app/
│  ├─ main.py
│  └─ requirements.txt
├─ dockerfile
├─ k8s/
│  ├─ deployment.yaml
│  └─ service.yaml
├─ terraform/
│  └─ main.tf
├─ .github/
│  └─ workflows/
│     ├─ ci.yml
│     └─ ci-cd.yml

