# Changelog

## [0.1.1] - 2026-07-20
### Fixed
- `spec.replicas` del `Deployment` ahora se omite por completo cuando `hpa.enabled: true`. Con
  el campo fijo en Git y ArgoCD en `selfHeal: true`, cada escalado del HPA se detectaba como
  drift y se revertía al valor de Git, y el HPA lo volvía a subir — loop infinito de
  creación/terminación de pods y la Application permanentemente `Degraded`. Mismo patrón que
  usa el chart starter oficial de Helm para este caso.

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
