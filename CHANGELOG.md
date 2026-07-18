# Changelog

## [0.1.0] - 2026-07-18
### Added
- Initial release: chart genérico para microservicios stateless (Deployment, Service,
  ServiceAccount con soporte IRSA, HPA/PDB/Ingress/ExternalSecret opcionales via toggles).
- `extraVolumes`/`extraVolumeMounts` como passthrough genérico — cada app declara solo lo que
  necesita (p.ej. nginx necesita `emptyDir` en `/var/cache/nginx`, `/var/run`, `/tmp`; un
  backend solo necesita `/tmp`).
- `externalSecret.enabled` usa `dataFrom.extract` (no mapeo campo por campo) — sincroniza un
  secreto JSON completo de Secrets Manager a un único `Secret` de Kubernetes.
- Defaults de seguridad no-root (`runAsNonRoot`, `readOnlyRootFilesystem`,
  `allowPrivilegeEscalation: false`, `capabilities.drop: [ALL]`) — mismo estándar que
  `nginx-app` en `k8s-learning/k8s/base/deployment.yaml`.
