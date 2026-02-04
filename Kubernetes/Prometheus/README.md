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


## Access Grafana via External IP
- In RancherDesktop a LoadBalancer service can be used to get an external IP address.
- Set up a service.yaml:
    - use the same `selector` as the original prometheus-stack-grafana service:
    - use the same port 3000, which is proposed for port forwarding of the original service


## Add an own Dashboard to Grafana
- To create an own dashboard in grafana, click under `Dashboards` on the button `new` and select `import`.
- For a first starting point a dashboard from Mischa can be used: [simple-namespace-overview.json](https://github.com/mischavandenburg/lab/blob/main/kubernetes/grafana/dashboards/simple-namespace-overview.json)
- Just paste the json code into the *Json Model* window and *Import* it.

