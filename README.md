# helm-app-chart

Chart genérico y reusable para microservicios stateless — pensado para que **más de un
proyecto** lo consuma con distintos `values.yaml`, en vez de escribir un chart nuevo por cada
microservicio. Usado por [`k8s-learning`](https://github.com/sergiohl1324/k8s-learning) para
desplegar `demo-backend-api` y `demo-frontend-web` desde el mismo chart.

## Patrón de uso (multi-source de ArgoCD)

El chart vive en este repo ("equipo de plataforma"); los `values` de cada app viven en el repo
de GitOps ("equipo de la app") — ver `k8s-learning/argocd/apps/microservices-appset.yaml` y
`k8s-learning/argocd/values/*.yaml`.

## Valores principales

| Key | Default | Descripción |
|---|---|---|
| `image.repository` / `image.tag` | `""` / `latest` | Imagen a desplegar |
| `containerPort` | `8080` | Puerto que expone el contenedor |
| `extraVolumes` / `extraVolumeMounts` | `[]` | Passthrough genérico para necesidades específicas (p.ej. `emptyDir` de nginx) |
| `ingress.enabled` / `ingress.groupName` | `false` / `""` | Habilita un `Ingress` ALB; `groupName` permite compartir un solo ALB entre varias apps |
| `externalSecret.enabled` / `remoteKey` | `false` / `""` | Sincroniza un secreto JSON de Secrets Manager completo a un `Secret` de K8s (`dataFrom.extract`) |
| `hpa.enabled` / `pdb.enabled` | `false` / `false` | Autoscaling y disruption budget opcionales |

Todos los defaults de seguridad (non-root, `readOnlyRootFilesystem`, capabilities drop ALL) ya
vienen activados — no hace falta repetirlos en cada `values.yaml`.
