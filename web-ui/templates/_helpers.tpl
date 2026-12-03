{{- define "web-ui.name" -}}
web-ui
{{- end }}

{{- define "web-ui.fullname" -}}
{{ .Release.Name }}
{{- end }}

{{- define "web-ui.labels" -}}
app.kubernetes.io/name: {{ include "web-ui.name" . }}
app.kubernetes.io/instance: {{ .Release.Name }}
app.kubernetes.io/managed-by: {{ .Release.Service }}
helm.sh/chart: {{ .Chart.Name }}-{{ .Chart.Version | replace "+" "_" }}
{{- end }}

{{- define "web-ui.selectorLabels" -}}
app.kubernetes.io/name: {{ include "web-ui.name" . }}
app.kubernetes.io/instance: {{ .Release.Name }}
{{- end }}
