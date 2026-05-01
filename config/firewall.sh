# UFW firewall rules for k3s cluster nodes.
# IPs live in firewall-private.sh (not committed to git).
# Usage: source config/firewall-private.sh && bash config/firewall.sh

set -euo pipefail

: "${HOME_SUBNET:?Set HOME_SUBNET in firewall-private.sh}"
: "${CLUSTER_NODES:?Set CLUSTER_NODES in firewall-private.sh}"
: "${ADMIN_IPS:?Set ADMIN_IPS in firewall-private.sh}"

sudo ufw reset
sudo ufw deny 19133
sudo ufw deny from 224.0.0.251 to any
sudo ufw deny from 224.0.0.1 to any
sudo ufw allow from any to ff02:0000:0000:0000:0000:0000:0000:0002
sudo ufw allow from 10.42.0.0/16 to any
sudo ufw allow from 10.43.0.0/16 to any
sudo ufw allow from "$HOME_SUBNET" to any port 443
sudo ufw allow from "$HOME_SUBNET" to any port 53
sudo ufw allow from "$HOME_SUBNET" to any port 19132 proto udp

# Allow all Pod-to-Pod and Pod-to-Host traffic
sudo ufw allow from 10.42.0.0/16
sudo ufw allow to 10.42.0.0/16

# Allow all Service-to-Pod and Service-to-Host traffic
sudo ufw allow from 10.43.0.0/16
sudo ufw allow to 10.43.0.0/16

for ip in $CLUSTER_NODES; do
  sudo ufw allow from $ip to any port 2381
  sudo ufw allow from $ip to any port 2379
  sudo ufw allow from $ip to any port 2380
  sudo ufw allow from $ip to any port 3001
  sudo ufw allow from $ip to any port 3260
  sudo ufw allow from $ip to any port 6443
  sudo ufw allow from $ip to any port 8472
  sudo ufw allow from $ip to any port 9091
  sudo ufw allow from $ip to any port 9100
  sudo ufw allow from $ip to any port 9500 proto tcp
  sudo ufw allow from $ip to any port 8472 proto udp
  sudo ufw allow from $ip to any port 10250
  sudo ufw allow from $ip to any port 10000:30000 proto tcp
done

for ip in $ADMIN_IPS; do
  sudo ufw allow from $ip to any port 22
  sudo ufw allow from $ip to any port 3001
  sudo ufw allow from $ip to any port 6443
  sudo ufw allow from $ip to any port 8888
  sudo ufw allow from $ip to any port 9091
  sudo ufw allow from $ip to any port 9100
  sudo ufw allow from $ip to any port 10250
done

sudo ufw enable
