# End-to-End Multi-Environment CI/CD & Kubernetes Delivery Pipeline (Harness)

An automated, multi-stage Continuous Delivery (CD) pipeline built with **Harness**, **Docker Buildx**, and **Kubernetes**, demonstrating progressive deployment from Pre-Production to Production with manual governance gates, Kubernetes RBAC isolation, and multi-architecture container support.

## Architecture Flow

GitHub Repository (Manifests) -> Harness Service (harness_calculator) + Multi-Arch Docker Hub Image (amd64 + arm64) -> Harness CD Pipeline (Calculator_CD):
1. **Stage 1 (`Deploy_PreProd`):** Kubernetes Rolling Deploy with steady-state verification -> Manual Approval Gate (`Approve_Prod_Release`)
2. **Stage 2 (`Deploy_Prod`):** Kubernetes Rolling Deploy to `harness-prod` namespace with automated stage rollback (`K8sRollingRollback`)

## Key Engineering Highlights

- **Multi-Stage Progressive Delivery:** Automated rolling deployments across isolated environments (`Pre-Prod` -> `Human Approval Gate` -> `Production`) with `K8sRollingRollback` configured on failure.
- **Multi-Architecture Container Builds (`linux/amd64` & `linux/arm64`):** Built and published cross-platform Docker manifests via `docker buildx` to support both x86 CI runners and Apple Silicon / ARM64 Kubernetes worker nodes seamlessly.
- **Pull-Based Hybrid Control Plane:** Connected Harness SaaS to a local Kubernetes cluster via an outbound-polling **Harness Kubernetes Delegate** and scoped Connectors—eliminating inbound firewall exposure or privileged `docker.sock` mounts.
- **Kubernetes RBAC & Namespace Isolation:** Configured dedicated namespaces (`harness-preprod`, `harness-prod`) with least-privilege `ServiceAccount` and `RoleBinding` policies for secure workload deployment.

## Repository Structure

- `K8sdeployment.yaml` — Kubernetes Deployment & NodePort Service manifests
- `README.md` — Architecture & pipeline documentation

## Verification Commands

- Check running pods across Pre-Prod and Production: `kubectl get pods -n harness && kubectl get pods -n harness-prod`
- Forward local port `8080` to the Production service: `kubectl port-forward svc/harness-calculator-svc 8080:80 -n harness-prod`
