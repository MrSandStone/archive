helm repo add argo https://argoproj.github.io/argo-helm --force-update
helm repo update argo

helm upgrade --install argocd argo/argo-cd \
  --version 10.20.0 \
  --namespace argocd \
  --create-namespace \
  --values applications/argocd/values.yaml \

kubectl apply -f argocd-apps/app-of-apps.yaml