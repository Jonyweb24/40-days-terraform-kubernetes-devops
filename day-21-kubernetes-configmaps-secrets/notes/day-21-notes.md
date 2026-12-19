# Day 21: Kubernetes ConfigMaps, Secrets & Resource Management

## Overview
Decoupled application configuration and sensitive credentials from container images using Kubernetes **ConfigMaps** and **Secrets**, and enforced container resource requests and limits within the `development` namespace.

---

## Core Concepts

### 1. ConfigMaps (`app-config`, `nginx-content`)
* **Purpose:** Stores non-sensitive configuration data as key-value pairs or configuration files.
* **Consumption Methods:**
  * **Environment Variables (`envFrom`):** Injects all keys from `app-config` directly into the container environment.
  * **Volume Mounts (`volumes` + `volumeMounts`):** Mounts `nginx-content` as read-only (`ro`) files inside `/usr/share/nginx/html/config`.

### 2. Secrets (`app-secret`)
* **Purpose:** Stores sensitive data (e.g., `DB_USER`, `DB_PASSWORD`) separately from pod specs.
* **Encoding vs. Encryption:** Kubernetes stores `Secret` data in **Base64-encoded** format (`data:` field). Base64 is encoding—not encryption—so RBAC policies and `.gitignore` rules are essential to prevent exposure.
* **Runtime Decoding:** When injected via `envFrom` (`secretRef`), Kubernetes automatically decodes the Base64 values into plain-text environment variables inside the running container.

### 3. Resource Requests & Limits
* **Requests (`100m` CPU, `128Mi` Memory):** Minimum resources guaranteed by the Kubernetes scheduler.
* **Limits (`250m` CPU, `256Mi` Memory):** Maximum ceiling the container can consume, resulting in a **Burstable** QoS class.

---