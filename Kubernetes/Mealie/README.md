# Example of the containerized Mealie-Application in Kubernetes

## Files:
- namespace.yaml: Creates an extra namespace for the mealie-application.
- deployment.yaml: Deploys a pod, containing the mealie container

## Setting up a Namespace for the Meali Application
- Create a file namespace.yaml: `k create namespace mealie --dry-run=client -o yaml > namespace.yaml`
- Deploy the namespace: `k apply -f namespace.yaml`
- Check for the new namespace: `k get namespaces`
- Set the new namespace as 'default'-namespace: `k config set-context --current --namespace=mealie`

## Deploy a Pod with the Mealie-Container
- First, a deployment file, based on some arbitrary image can be generated:
  Create a file deployment.yaml: `k create deployment mealie --image=nginx --dry-run=client -o yaml > deployment.yaml`
- Adjust the deployment to use the mealie image.
- Apply the deployment: `k apply -f deployment.yaml`
- For a first try, use port-forwarding to connect to the application: `k port-forward pods/mealie-<id> 9000`
