FROM debian:stable-slim

ENV DEBIAN_FRONTEND=noninteractive
RUN apt-get update && \
    apt-get install -y --no-install-recommends \
      monitorix rrdtool perl \
      libwww-perl libmailtools-perl libmime-lite-perl \
      librrds-perl libdbi-perl libxml-simple-perl \
      libhttp-server-simple-perl libconfig-general-perl \
      libio-socket-ssl-perl ca-certificates \
      iproute2 iptables && \
    apt-get clean && rm -rf /var/lib/apt/lists/*

VOLUME ["/var/lib/monitorix", "/var/log/monitorix", "/etc/monitorix"]
EXPOSE 8080
CMD ["/usr/bin/monitorix", "-n", "-c", "/etc/monitorix/monitorix.conf"]
