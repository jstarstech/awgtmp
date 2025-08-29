FROM ubuntu:latest

RUN apt-get update && apt-get install -y \
    iptables \
    iproute2 \
    iputils-ping \
    nano \
    qrencode && rm -rf /var/lib/apt/lists/*

COPY ./bin/* /usr/bin/

RUN chmod +x /usr/bin/*

WORKDIR /etc/amnezia/amneziawg

COPY ./entrypoint.sh /entrypoint.sh

RUN chmod +x /usr/bin/* && chmod +x /entrypoint.sh

CMD ["/entrypoint.sh"]