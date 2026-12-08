# Day 18 — Command Reference

## Deployment
kubectl apply -f nginx-deployment.yaml
kubectl get deployments
kubectl describe deployment nginx-deployment

## ReplicaSet
kubectl get rs
kubectl get replicasets

## Pods
kubectl get pods -o wide
kubectl get pods -l app=nginx-deployment
kubectl get deployment,replicaset,pods

## Scaling
kubectl scale deployment nginx-deployment --replicas=5
kubectl scale deployment nginx-deployment --replicas=3

## Rolling Update
kubectl apply -f nginx-deployment.yaml
kubectl rollout status deployment/nginx-deployment
kubectl rollout history deployment/nginx-deployment

## Rollback
kubectl rollout undo deployment/nginx-deployment

## Debugging
kubectl describe deployment nginx-deployment
kubectl get events --sort-by=.metadata.creationTimestamp
kubectl get pods -o wide