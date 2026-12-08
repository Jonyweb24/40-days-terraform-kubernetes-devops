# Day 18 — Kubernetes Deployments and ReplicaSets

## 1. What is a Deployment?
A Deployment manages application Pods and maintains
the desired state of an application.

## 2. What is a ReplicaSet?
A ReplicaSet ensures that the desired number of
Pod replicas are running.

## 3. Kubernetes Resource Hierarchy

Deployment
    |
    v
ReplicaSet
    |
    v
Pods
    |
    v
Containers

## 4. Replicas
replicas: 3

This means Kubernetes should maintain three Pods.

## 5. Self-Healing
When a Pod managed by a Deployment is deleted,
the ReplicaSet creates a replacement Pod.

## 6. Scaling
kubectl scale deployment nginx-deployment --replicas=5

Scaling changes the desired number of Pods.

## 7. Rolling Update
A Rolling Update gradually replaces old Pods
with new Pods.

## 8. Rollback
kubectl rollout undo deployment/nginx-deployment

Rollback returns the Deployment Pod template
to a previous revision.

## 9. Important Commands
- kubectl get deployments
- kubectl get rs
- kubectl get pods
- kubectl describe deployment nginx-deployment
- kubectl scale deployment nginx-deployment --replicas=5
- kubectl rollout status deployment/nginx-deployment
- kubectl rollout history deployment/nginx-deployment
- kubectl rollout undo deployment/nginx-deployment

## 10. Important Learning
Deployment manages ReplicaSets.
ReplicaSets maintain the desired number of Pods.
Pods run containers.