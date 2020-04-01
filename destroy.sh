gcloud config set project ttowne-sc-lab
echo Y |gcloud beta container clusters delete cluster-1 --zone northamerica-northeast1-c
gcloud sql instances patch zabbix-poc2 --activation-policy NEVER
