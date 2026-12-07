# Day 17 — Kubernetes kubectl, YAML and Pods

## 1. What is kubectl?
kubectl is the command-line tool used to communicate
with and manage a Kubernetes cluster.

## 2. What is a Pod?
A Pod is the smallest deployable unit in Kubernetes.
It can contain one or more containers.

## 3. What is YAML?
YAML is a human-readable data serialization format.
Kubernetes uses YAML manifests to describe resources.

## 4. Kubernetes Manifest Structure
- apiVersion: Kubernetes API version
- kind: Resource type
- metadata: Name, labels and annotations
- spec: Desired configuration

## 5. Imperative vs Declarative
Imperative:
kubectl run nginx-test --image=nginx:1.27

Declarative:
kubectl apply -f nginx-pod.yaml

## 6. Important Pod Commands
- kubectl get pods
- kubectl describe pod nginx-pod
- kubectl logs nginx-pod
- kubectl exec -it nginx-pod -- /bin/sh
- kubectl delete pod nginx-pod
- kubectl get events

## 7. Port Forwarding
kubectl port-forward pod/nginx-pod 8080:80

Local port 8080 forwards traffic to Pod port 80.

## 8. Important Status
- Pending
- Running
- Completed
- ErrImagePull
- ImagePullBackOff
- CrashLoopBackOff

## 9. Important Learning
A standalone Pod does not automatically recreate
itself after deletion.

A Deployment manages Pods and maintains the
desired number of replicas.