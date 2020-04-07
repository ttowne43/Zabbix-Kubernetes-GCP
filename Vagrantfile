# -*- mode: ruby -*-
# vi: set ft=ruby :

$script = <<SCRIPT
#yum update -y
#yum install docker -y
sed -i.bak '/swap/d' /etc/fstab

dnf config-manager --add-repo=https://download.docker.com/linux/centos/docker-ce.repo
dnf -y install docker-ce --nobest

#systemctl enable docker
#systemctl start docker
#sed -i.bak '/swap/d' /etc/fstab
swapoff -a
rm -f /swapfile

#cat <<EOF > /etc/hosts
#127.0.0.1   localhost localhost.localdomain localhost4 localhost4.localdomain4
#::1         localhost localhost.localdomain localhost6 localhost6.localdomain6
#192.168.202.10 node-0
#192.168.202.11 node-1
#192.168.202.12 node-2
#192.168.202.13 node-3
#EOF

cat <<EOF > /etc/yum.repos.d/kubernetes.repo
[kubernetes]
name=Kubernetes
baseurl=https://packages.cloud.google.com/yum/repos/kubernetes-el7-x86_64
enabled=1
gpgcheck=1
repo_gpgcheck=1
gpgkey=https://packages.cloud.google.com/yum/doc/yum-key.gpg https://packages.cloud.google.com/yum/doc/rpm-package-key.gpg
EOF
yum install -y kubelet kubeadm kubectl
systemctl enable docker
systemctl start docker
systemctl enable kubelet
systemctl start kubelet

setenforce 0
cat <<EOF > /etc/selinux/config
SELINUX=disabled
SELINUXTYPE=targeted
EOF

cat << EOF | sudo tee /etc/sysctl.d/k8s.conf
net.bridge.bridge-nf-call-ip6tables = 1
net.bridge.bridge-nf-call-iptables = 1
EOF
sudo sysctl --system

SCRIPT


ENV['VAGRANT_DEFAULT_PROVIDER'] = 'libvirt'


Vagrant.configure("2") do |config|
(0..1).each do |i|
  ##### DEFINE VM #####
  config.vm.define "node-#{i}" do |config|
  config.vm.hostname = "node-#{i}"
  config.vm.box = "centos/8"
  config.vm.box_check_update = false
#  config.vm.network "private_network", ip: "192.168.202.1#{i}"
#  config.vm.storage_pool_name "nvme"
  config.vm.provision "shell", inline: $script
  config.vm.provider :libvirt do |v|
    v.management_network_name = "vagrant-libvirt"
    v.management_network_address = "192.168.202.0/24"
    v.memory = 2048
    v.cpus = 4
    v.storage_pool_name = "nvme"
    end
  end
end
end

