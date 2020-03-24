# Use the official image as a parent image
FROM zabbix/zabbix-agent:alpine-latest
RUN mkdir -p /var/lib/zabbix/externalscripts
# Set the working directory
WORKDIR /var/lib/zabbix/externalscripts

# Copy the file from your host to your current location
COPY ssl_cert_check.sh .
USER root
# Run the command inside your image filesystem
RUN apk add openssl
WORKDIR /var/lib/zabbix
USER zabbix

# Inform Docker that the container is listening on the specified port at runtime.
#EXPOSE 8080

# Run the specified command within the container.
#CMD [ "npm", "start" ]

# Copy the rest of your app's source code from your host to your image filesystem.
#COPY . .
