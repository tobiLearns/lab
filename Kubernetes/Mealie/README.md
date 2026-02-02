# Example of the containerized Mealie-Application in Kubernetes

## Files:
- namespace.yaml: Creates an extra namespace for the mealie-application.
- deployment.yaml: Deploys a pod, containing the mealie container
- service.yaml: Creates a service, connected to the mealie pod
- storage.yaml: Creates a persistent volume claim.
- deployment-persistent-storage.yaml: Alternative deployment of the mealie pod, using a persistent volume claim.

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

## Setting up a Service
- Create a service for the mealie deployment: `k expose deployment mealie --port 9000`
- Generate service.yaml from exposed service: `k get service mealie -o yaml > service.yaml`
- Delete former exposed service: `k delete svc mealie`
- Deploy from service.yaml: `k apply -f service.yaml`

## Setting up a Persistent Volume Claim
- Copy example code for PersistentVolumeClaim from Kubernetes docs.
- Save as file storage.yaml
- Add PersistentVolumeClaim to deployment.
- Apply new deployment: `k apply -f deployment-persistent-volume.yaml`

