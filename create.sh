gcloud config set project keystone-infrastructure
gcloud beta sql instances create keystone-infrastructure-db --database-version=MYSQL_5_7 --tier=db-n1-standard-1 --zone=northamerica-northeast1-c --root-password=pas6375NHqvpohJd --storage-size=100 --no-assign-ip --network=default --backup --backup-start-time=07:00

#gcloud config set project ttowne-sc-lab
#gcloud sql instances patch zabbix-poc2 --activation-policy ALWAYS
gcloud sql instances patch keystone-infrastructure-db1 --activation-policy ALWAYS

#gcloud beta container --project "ttowne-sc-lab" clusters create "cluster-1" --zone "northamerica-northeast1-c" --no-enable-basic-auth --cluster-version "1.14.10-gke.27" --machine-type "n1-standard-1" --image-type "COS" --disk-type "pd-standard" --disk-size "100" --metadata disable-legacy-endpoints=true --scopes "https://www.googleapis.com/auth/devstorage.read_only","https://www.googleapis.com/auth/logging.write","https://www.googleapis.com/auth/monitoring","https://www.googleapis.com/auth/servicecontrol","https://www.googleapis.com/auth/service.management.readonly","https://www.googleapis.com/auth/trace.append" --num-nodes "3" --enable-stackdriver-kubernetes --enable-ip-alias --network "projects/ttowne-sc-lab/global/networks/default" --subnetwork "projects/ttowne-sc-lab/regions/northamerica-northeast1/subnetworks/default" --default-max-pods-per-node "110" --no-enable-master-authorized-networks --addons HorizontalPodAutoscaling,HttpLoadBalancing --enable-autoupgrade --enable-autorepair
gcloud beta container --project "keystone-infrastructure" clusters create "ki-cluster-1" --zone "northamerica-northeast1-c" --no-enable-basic-auth --cluster-version "1.14.10-gke.27" --machine-type "n1-standard-1" --image-type "COS" --disk-type "pd-standard" --disk-size "100" --metadata disable-legacy-endpoints=true --scopes "https://www.googleapis.com/auth/devstorage.read_only","https://www.googleapis.com/auth/logging.write","https://www.googleapis.com/auth/monitoring","https://www.googleapis.com/auth/servicecontrol","https://www.googleapis.com/auth/service.management.readonly","https://www.googleapis.com/auth/trace.append" --num-nodes "3" --enable-stackdriver-kubernetes --enable-ip-alias --network "projects/keystone-infrastructure/global/networks/default" --subnetwork "projects/keystone-infrastructure/regions/northamerica-northeast1/subnetworks/default" --default-max-pods-per-node "110" --no-enable-master-authorized-networks --addons HorizontalPodAutoscaling,HttpLoadBalancing --enable-autoupgrade --enable-autorepair
gcloud container clusters get-credentials ki-cluster-1 --zone northamerica-northeast1-c --project keystone-infrastructure


cd ~/zabbix-docker
kubectl apply -f namespace-dev.yaml,namespace-test.yaml,namespace-prod.yaml
#gcloud container clusters get-credentials cluster-1 --zone northamerica-northeast1-c --project keystone-infrastructure
kubectl apply -f zabbix-server-agent-deployment.yaml,zabbix-server-agent-service.yaml,zabbix-server-deployment.yaml,zabbix-server-service.yaml,zabbix-web-deployment.yaml -n development
kubectl apply -f grafana/grafana-service.yaml,grafana/grafana-deployment.yaml -n test
#kubectl apply -f kubernetes.yaml -n production
#kubectl expose deployment zabbix-web --type=LoadBalancer --name=zabbix-web-lb --port=443 --target-port=443 -n development
kubectl apply -f zabbix-web-service1.yaml,zabbix-lb-ingress.yaml -n development
