# Day 19 — Command Reference

## Cluster Check
minikube status
kubectl get nodes
kubectl get deployments
kubectl get pods -o wide

## ClusterIP
kubectl apply -f clusterip-service.yaml
kubectl get svc
kubectl describe svc nginx-service
kubectl port-forward service/nginx-service 8080:80

## NodePort
kubectl apply -f nodeport-service.yaml
kubectl get svc
minikube service nginx-nodeport --url

## Endpoints
kubectl get endpoints nginx-service
kubectl get endpointslices \
  -l kubernetes.io/service-name=nginx-service

## Labels and Selectors
kubectl get pods --show-labels
kubectl get pods -l app=nginx-deployment

## Debugging
kubectl describe svc nginx-service
kubectl get events --sort-by=.metadata.creationTimestamp
kubectl get pods -o wide
kubectl logs <POD-NAME>

## Cleanup
kubectl delete -f wrong-selector-service.yaml