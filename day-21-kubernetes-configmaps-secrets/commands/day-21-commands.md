
## Key Commands & Verification

```bash
# Inspect ConfigMap and Secret (Base64 encoded)
kubectl get cm app-config -n development -o yaml
kubectl get secret app-secret -n development -o yaml

# Manually decode a specific Secret key
kubectl get secret app-secret -n development -o jsonpath='{.data.DB_PASSWORD}' | base64 -d; echo ""

# Verify injected environment variables inside the Deployment pod
kubectl exec -n development deploy/nginx-config-demo -- printenv | grep -E 'DB_USER|DB_PASSWORD'

# Verify mounted ConfigMap files
kubectl exec -n development deploy/nginx-config-demo -- ls -la /usr/share/nginx/html/config
# some other commands to debug
kubectl get configmaps -n development — Lists ConfigMaps in development to confirm non-sensitive config keys exist before referencing them.
kubectl get secrets -n development — Lists Secrets in development to verify the Secret name and type before mounting or injecting it.
kubectl get deployments -n development — Shows Deployment rollout status and replica counts to confirm controllers are healthy.
kubectl get pods -n development — Lists running Pod names, readiness, and restart counts so you can target exact Pods.
kubectl describe deployment nginx-config-demo -n development — Displays selector, strategy, ReplicaSet history, and controller events for the Deployment.
kubectl describe pod <POD-NAME> -n development — Shows envFrom mappings, volume mounts, container state, and scheduling/runtime events for one Pod.
kubectl get events -n development --sort-by=.metadata.creationTimestamp — Prints namespace events in chronological order to trace failures, restarts, or mount errors.