# Day 23: Kubernetes Resource Requests and Limits

## 1. CPU
- 1000m = 1 CPU
- 500m = 0.5 CPU
- 250m = 0.25 CPU

## 2. Memory
- 128Mi = 128 Mebibytes
- 256Mi = 256 Mebibytes
- 1Gi = 1024 MiB

## 3. Requests
- Used by Kubernetes Scheduler.
- Represents the resource requirement for scheduling.
- Actual usage can exceed requests.

## 4. Limits
- CPU limit controls maximum CPU usage.
- CPU excess can cause throttling.
- Memory excess can cause OOMKilled.

## 5. ResourceQuota
- Controls aggregate resource usage in a Namespace.
- Can limit CPU, Memory and Pod count.

## 6. LimitRange
- Sets default requests and limits.
- Defines minimum and maximum resource values.

## 7. QoS Classes
- Guaranteed
- Burstable
- BestEffort

## 8. Monitoring
kubectl top nodes
kubectl top pods -A
kubectl describe pod <POD-NAME>

## 9. Important Errors
- Pending
- Insufficient CPU
- Insufficient Memory
- OOMKilled
- Exceeded quota
- CPU throttling

## 10. Production Best Practices
- Measure before setting resource values.
- Avoid unnecessarily low CPU limits.
- Set suitable Memory limits.
- Monitor actual resource usage.
- Use ResourceQuota and LimitRange.