https://github.com/amnezia-vpn/amneziawg-go
https://github.com/zeozeozeo/amneziawg-client-docker

```sh
git clone https://github.com/jstarstech/awgtmp
docker build -t amneziawg:latest ./build
docker compose up -d

docker compose exec amneziawg bash
```

```yaml
services:
  amneziawg:
    command: ["sh", "-c", "while true; do sleep 3600; done"]
networks:
  vpn_macvlan:
    driver: macvlan
    driver_opts:
      parent: eth0 # Your host interface
    ipam:
      config:
        - subnet: 192.168.1.0/24
          gateway: 192.168.1.1
```

```bash
sysctl -w net.ipv4.ip_forward=1
echo "net.ipv4.ip_forward = 1" > /etc/sysctl.conf
sudo sysctl -p

mkdir -p ~/awg
cd ~/awg
add-apt-repository -y ppa:amnezia/ppa
apt install -y amneziawg

awg --version

modinfo amneziawg | grep ver
apt install curl wget python3 python3-pip
pip3 install qrcode

mkdir -p ~/awg
cd ~/awg
wget -O awgcfg.py https://gist.githubusercontent.com/remittor/8c3d9ff293b2ba4b13c367cc1a69f9eb/raw/awgcfg.py

awg-quick up awg0
```
