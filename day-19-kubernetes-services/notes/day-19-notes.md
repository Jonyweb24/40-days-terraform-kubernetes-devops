# Day 19 — Kubernetes Services and Networking

## 1. What is a Service?
A Service provides a stable network endpoint
to access a group of matching Pods.

## 2. Why do we need Services?
- Pod IP addresses can change.
- Services provide stable access.
- Services help route traffic to matching Pods.
- Applications can use Service DNS names.

## 3. Labels and Selectors
Labels identify Kubernetes resources.
Selectors find Pods using matching labels.

## 4. Service Types

### ClusterIP
Default Service type.
Used for internal cluster communication.

### NodePort
Exposes a Service through a port on Kubernetes nodes.
Default NodePort range: 30000-32767.

### LoadBalancer
Exposes a Service using an external load balancer,
usually integrated with a cloud provider.

## 5. Important Ports

port:
The port exposed by the Service.

targetPort:
The port used by the backend Pod.

nodePort:
The port exposed on the Kubernetes node.

## 6. EndpointSlices
EndpointSlices store backend endpoint information
for Kubernetes Services.

## 7. Service DNS
Same namespace:
http://nginx-service

Fully qualified:
nginx-service.default.svc.cluster.local

## 8. Important Commands
- kubectl get svc
- kubectl describe svc nginx-service
- kubectl get endpoints nginx-service
- kubectl get endpointslices
- kubectl get pods --show-labels
- kubectl port-forward service/nginx-service 8080:80
- minikube service nginx-nodeport --url

## 9. Important Learning
A Service uses selectors to find matching Pods.
If selectors do not match Pod labels, the Service
may have no backend endpoints.