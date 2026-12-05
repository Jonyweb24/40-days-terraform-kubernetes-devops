# Day 16 - Kubernetes Commands

## Docker
docker --version
docker info
docker ps

## Minikube
minikube version
minikube config set driver docker
minikube start --driver=docker
minikube status
minikube stop

## kubectl
kubectl version --client
kubectl config current-context
kubectl config get-contexts
kubectl cluster-info

## Nodes
kubectl get nodes
kubectl get nodes -o wide
kubectl describe node minikube

## Namespaces
kubectl get namespaces

## Pods
kubectl get pods -A
kubectl get pods -n kube-system

## Services
kubectl get services -A

## Deployments
kubectl get deployments -A

## Minikube Addons
minikube addons list