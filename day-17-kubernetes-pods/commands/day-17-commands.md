# Day 17 — Command Reference

## Cluster Check
minikube status
kubectl get nodes -o wide
kubectl get pods -n kube-system

## Pod Management
kubectl apply -f nginx-pod.yaml
kubectl get pods
kubectl get pods -o wide
kubectl describe pod nginx-pod

## Application Testing
kubectl port-forward pod/nginx-pod 8080:80
curl http://127.0.0.1:8080

## Container Debugging
kubectl exec -it nginx-pod -- /bin/sh
kubectl logs nginx-pod
kubectl logs -f nginx-pod
kubectl get events --sort-by=.metadata.creationTimestamp

## Pod Inspection
kubectl get pod nginx-pod -o yaml
kubectl get pods --show-labels
kubectl get pods -l app=nginx

## Resource Management
kubectl delete pod nginx-pod
kubectl apply -f nginx-pod.yaml
kubectl get pods -wc