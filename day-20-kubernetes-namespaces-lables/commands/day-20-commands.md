# Day 20 — Command Reference

## Namespace
kubectl get ns
kubectl describe ns development
kubectl get pods -n development
kubectl get deployments -A
kubectl get pods -A

## Context
kubectl config current-context
kubectl config view --minify
kubectl config set-context --current --namespace=development
kubectl config set-context --current --namespace=testing
kubectl config set-context --current --namespace=default

## Labels
kubectl get pods --show-labels
kubectl get pods -l app=nginx
kubectl get pods -l environment=development
kubectl get pods -l app=nginx,environment=development
kubectl label pod POD_NAME tier=frontend
kubectl label deployment nginx-app team=backend -n development
kubectl label deployment nginx-app team=platform --overwrite -n development
kubectl label deployment nginx-app team- -n development

## Set-based Selectors
kubectl get pods -A -l 'environment in (development,testing)'
kubectl get pods -A -l 'environment notin (production)'

## ResourceQuota
kubectl apply -f dev-resource-quota.yaml
kubectl get resourcequota -n development
kubectl describe resourcequota development-quota -n development

## Debugging
kubectl get pods -A --show-labels
kubectl get all -n development
kubectl describe deployment nginx-app -n development

## Cleanup
kubectl delete -f dev-resource-quota.yaml
kubectl delete -f dev-deployment.yaml
kubectl delete -f test-deployment.yaml
kubectl delete -f prod-deployment.yaml
