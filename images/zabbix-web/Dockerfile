# Use the official image as a parent image
# docker image build -t us.gcr.io/ttowne-sc-lab/alpine-web-nginx-mysql-sc:latest .
# docker push us.gcr.io/ttowne-sc-lab/alpine-web-nginx-mysql-sc:latest
FROM zabbix/zabbix-web-nginx-mysql:alpine-latest
RUN mkdir -p /etc/ssl/nginx
# Set the working directory
WORKDIR /etc/ssl/nginx

# Copy the file from your host to your current location
COPY etc-ssl-nginx/* /etc/ssl/nginx/
#USER root
# Run the command inside your image filesystem
#RUN apk add openssl
#WORKDIR /var/lib/zabbix
#USER zabbix

# Inform Docker that the container is listening on the specified port at runtime.
#EXPOSE 8080

# Run the specified command within the container.
#CMD [ "npm", "start" ]

# Copy the rest of your app's source code from your host to your image filesystem.
#COPY . .
