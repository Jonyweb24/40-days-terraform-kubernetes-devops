# Cluster check
minikube status
kubectl get nodes
kubectl get pods -A

# Namespace
kubectl apply -f manifests/namespace.yaml
kubectl get ns day22-probes

# Deployments
kubectl apply -f manifests/nginx-probes.yaml
kubectl get deployments -n day22-probes
kubectl get pods -n day22-probes -o wide

# Watch Pod status
kubectl get pods -n day22-probes -w

# Describe and logs
kubectl describe pod <POD-NAME> -n day22-probes
kubectl logs <POD-NAME> -n day22-probes
kubectl logs <POD-NAME> -n day22-probes --previous

# Service and endpoints
kubectl get svc -n day22-probes
kubectl get endpointslices -n day22-probes

# Rollout
kubectl rollout status deployment/nginx-probes -n day22-probes
kubectl rollout restart deployment/nginx-probes -n day22-probes
kubectl rollout history deployment/nginx-probes -n day22-probes

# Port forwarding
kubectl port-forward service/nginx-probes-service 8080:80 -n day22-probes
curl -I http://localhost:8080