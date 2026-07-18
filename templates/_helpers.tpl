{{- define "app-chart.fullname" -}}
{{- .Values.nameOverride | default .Release.Name -}}
{{- end -}}

{{- define "app-chart.labels" -}}
app.kubernetes.io/name: {{ include "app-chart.fullname" . }}
app.kubernetes.io/managed-by: {{ .Release.Service }}
app.kubernetes.io/part-of: k8s-learning
{{- end -}}

{{- define "app-chart.selectorLabels" -}}
app.kubernetes.io/name: {{ include "app-chart.fullname" . }}
{{- end -}}
