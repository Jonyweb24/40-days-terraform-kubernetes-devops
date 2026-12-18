# Day 20 — Kubernetes Namespaces, Labels and Selectors

## 1. What is a Namespace?
A Namespace logically separates Kubernetes resources
inside the same cluster.

## 2. Common Namespaces
- default
- kube-system
- kube-public
- kube-node-lease

## 3. Why use Namespaces?
- Environment separation
- Team separation
- Resource organization
- RBAC access control
- ResourceQuota management

## 4. Namespace Commands
kubectl get namespaces
kubectl create namespace development
kubectl describe namespace development
kubectl get pods -n development
kubectl get deployments -A

## 5. Context Namespace
kubectl config set-context --current --namespace=development

Return to default:
kubectl config set-context --current --namespace=default

## 6. What are Labels?
Labels are key-value metadata used to identify
and organize Kubernetes resources.

Example:
app: nginx
environment: development
team: backend

## 7. What are Selectors?
Selectors find resources using matching labels.

Example:
kubectl get pods -l app=nginx

Multiple labels:
kubectl get pods -l app=nginx,environment=development

## 8. Label Commands
kubectl get pods --show-labels
kubectl label pod POD_NAME tier=frontend
kubectl label deployment nginx-app team=backend -n development
kubectl label deployment nginx-app team-
kubectl label deployment nginx-app team=platform --overwrite -n development

## 9. Selector Types
Equality-based:
kubectl get pods -l app=nginx
kubectl get pods -l environment!=production

Set-based:
kubectl get pods -l 'environment in (development,testing)'
kubectl get pods -l 'environment notin (production)'

## 10. Service DNS
service-name.namespace.svc.cluster.local

## 11. ResourceQuota
ResourceQuota limits the total resource consumption
allowed inside a Namespace.

## 12. Labels vs Annotations
Labels identify and group resources.
Annotations store additional metadata.

## 13. Important Learning
Namespaces organize resources.
Labels identify resources.
Selectors find matching resources.
