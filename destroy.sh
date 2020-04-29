#gcloud config set project ttowne-sc-lab
echo Y |gcloud beta container clusters delete ki-cluster-1 --zone northamerica-northeast1-c
gcloud sql instances patch keystone-infrastructure-db --activation-policy NEVER
