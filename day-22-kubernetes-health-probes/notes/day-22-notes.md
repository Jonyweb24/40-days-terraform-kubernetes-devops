# Day 22: Kubernetes Health Probes

## 1. Liveness Probe
- Checks whether the container is healthy.
- If it repeatedly fails, Kubernetes restarts the container.
- Useful for detecting deadlocks and application hangs.

## 2. Readiness Probe
- Checks whether the application can receive traffic.
- If it fails, the Pod is removed from ready Service endpoints.
- It does not restart the container.

## 3. Startup Probe
- Checks whether the application has completed startup.
- Liveness and Readiness probes are held back until startup succeeds.
- Useful for slow-starting applications.

## Probe Handlers
- HTTP: Checks HTTP response.
- TCP: Checks whether a TCP connection can be established.
- Exec: Runs a command inside the container.
- gRPC: Checks gRPC health protocol.

## Important Parameters
- initialDelaySeconds
- periodSeconds
- timeoutSeconds
- failureThreshold
- successThreshold

## Production Best Practices
- Keep liveness checks independent of temporary database outages.
- Use readiness to control traffic.
- Use startup probes for slow-starting applications.
- Keep health-check endpoints lightweight.
- Avoid overly aggressive probe intervals.