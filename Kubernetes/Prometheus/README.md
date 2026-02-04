# Monitoring Kubernetes with Prometheus

## Install prometheus:
  ```
  helm repo add prometheus-community https://prometheus-community.github.io/helm-charts
  helm repo update
  helm install prometheus-stack oci://ghcr.io/prometheus-community/charts/kube-prometheus-stack --namespace=monitoring --create-namespace
  ```
  If namespace 'monitoring' already exists and/or current namespace is 'monitoring', ommit the last two parameters.


## Login to Grafana
- To get the admin password of your grafana, use `get secrets` (as prposed after prometheus installation):
  `kubectl --namespace monitoring get secrets prometheus-stack-grafana -o jsonpath="{.data.admin-password}" | base64 -d ; echo`

