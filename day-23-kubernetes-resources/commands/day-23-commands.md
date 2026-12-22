# Pod status
kubectl get pods -n day23-resources

# Detailed Pod information
kubectl describe pod <POD-NAME> -n day23-resources

# Namespace quota
kubectl describe resourcequota -n day23-resources

# LimitRange
kubectl describe limitrange -n day23-resources

# Node capacity and allocation
kubectl describe nodes

# Actual usage
kubectl top pods -n day23-resources --containers

# Events
kubectl get events -n day23-resources \
  --sort-by=.metadata.creationTimestamp

  # Cluster check
minikube status
kubectl get nodes
kubectl describe nodes

# Namespace
kubectl apply -f manifests/namespace.yaml
kubectl get ns day23-resources

# Deployment
kubectl apply -f manifests/nginx-resources.yaml
kubectl get deployments -n day23-resources
kubectl get pods -n day23-resources

# Inspect resources
kubectl describe pod <POD-NAME> -n day23-resources
kubectl get deployment nginx-resource-demo -n day23-resources -o yaml

# Metrics Server
minikube addons enable metrics-server
kubectl top nodes
kubectl top pods -n day23-resources
kubectl top pods -n day23-resources --containers

# ResourceQuota
kubectl apply -f manifests/resource-quota.yaml
kubectl get resourcequota -n day23-resources
kubectl describe resourcequota -n day23-resources

# LimitRange
kubectl apply -f manifests/limit-range.yaml
kubectl get limitrange -n day23-resources
kubectl describe limitrange -n day23-resources

# QoS Class
kubectl get pods -n day23-resources \
  -o custom-columns=NAME:.metadata.name,QOS:.status.qosClass

# Events
kubectl get events -n day23-resources \
  --sort-by=.metadata.creationTimestamp

# Server-side validation
kubectl apply --dry-run=server -f manifests/nginx-resources.yaml