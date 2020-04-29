#GOOGLE_CLOUD_PROJECT needs to be set like "gcloud config set project MYNAME-sc-lab"
#Create DB and note IP
gcloud beta sql instances create keystone-infrastructure-db --database-version=MYSQL_5_7 --tier=db-n1-standard-1 --zone=northamerica-northeast1-c --root-password=pas6375NHqvpohJd --storage-size=100 --no-assign-ip --network=default --backup --backup-start-time=07:00
export SQL_IP=`gcloud beta sql instances list | grep 10 |awk '{print $6}'`
echo $SQL_IP
#Add DB IP to deployments  
sed -i -e "s/[0-9]\{1,3\}\.[0-9]\{1,3\}\.[0-9]\{1,3\}\.[0-9]\{1,3\}/$SQL_IP/g" zabbix-server-deployment.yaml zabbix-web-deployment.yaml

#Create kubernetes cluster
gcloud beta container --project "$GOOGLE_CLOUD_PROJECT" clusters create "ki-cluster-1" --zone "northamerica-northeast1-c" --no-enable-basic-auth --cluster-version "1.14.10-gke.27" --machine-type "n1-standard-1" --image-type "COS" --disk-type "pd-standard" --disk-size "100" --metadata disable-legacy-endpoints=true --scopes "https://www.googleapis.com/auth/devstorage.read_only","https://www.googleapis.com/auth/logging.write","https://www.googleapis.com/auth/monitoring","https://www.googleapis.com/auth/servicecontrol","https://www.googleapis.com/auth/service.management.readonly","https://www.googleapis.com/auth/trace.append" --num-nodes "3" --enable-stackdriver-kubernetes --enable-ip-alias --network "projects/$GOOGLE_CLOUD_PROJECT/global/networks/default" --subnetwork "projects/$GOOGLE_CLOUD_PROJECT/regions/northamerica-northeast1/subnetworks/default" --default-max-pods-per-node "110" --no-enable-master-authorized-networks --addons HorizontalPodAutoscaling,HttpLoadBalancing --enable-autoupgrade --enable-autorepair
gcloud container clusters get-credentials ki-cluster-1 --zone northamerica-northeast1-c --project $GOOGLE_CLOUD_PROJECT


#Create Zabbix environment
kubectl apply -f namespace-dev.yaml,namespace-test.yaml,namespace-prod.yaml
#Add Horizonal Pod Autoscaler if needed
#kubectl apply -f hpa/components.yaml
kubectl apply -f zabbix-server-agent-deployment.yaml,zabbix-server-agent-service.yaml,zabbix-server-deployment.yaml,zabbix-server-service.yaml,zabbix-web-deployment.yaml -n development
kubectl apply -f grafana/grafana-service.yaml,grafana/grafana-deployment.yaml -n test
kubectl apply -f zabbix-web-service1.yaml,zabbix-lb-ingress.yaml -n development
