# Kubernetes Architecture

## Control Plane

- API Server:
  Main API entry point.

- etcd:
  Cluster data store.

- Scheduler:
  Selects suitable nodes for Pods.

- Controller Manager:
  Maintains desired state.

## Worker Node

- kubelet:
  Node agent.

- Container Runtime:
  Runs containers.

- kube-proxy:
  Service networking rules
  or equivalent implementation.

## Workflow

kubectl
   |
   v
API Server
   |
   v
etcd

Scheduler selects a Node.

kubelet ensures the Pod runs.

Container Runtime starts containers.