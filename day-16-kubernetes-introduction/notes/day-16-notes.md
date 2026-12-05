# Day 16 - Kubernetes Introduction

## What is Kubernetes?
Kubernetes is a container orchestration platform.

## Why Kubernetes?
- Container Orchestration
- Scaling
- Self-healing
- Service Discovery
- Declarative Management

## Kubernetes Architecture

### Control Plane
1. kube-apiserver
2. etcd
3. kube-scheduler
4. kube-controller-manager

### Worker Node
1. kubelet
2. Container Runtime
3. kube-proxy (or equivalent networking)

## Minikube
Minikube runs a local Kubernetes cluster.

## kubectl
kubectl is the command-line tool
used to communicate with Kubernetes.

## Important Commands

- minikube start
- minikube status
- minikube stop
- minikube delete
- kubectl cluster-info
- kubectl get nodes
- kubectl get pods -A
- kubectl get namespaces
- kubectl describe node minikube