FROM ubuntu:24.04

ARG DEBIAN_FRONTEND=noninteractive
ARG SSH_PUBLIC_KEY

RUN apt-get update \
    && apt-get install -y --no-install-recommends \
       ca-certificates \
       openssh-server \
       python3 \
       sudo \
    && rm -rf /var/lib/apt/lists/* \
    && mkdir -p /run/sshd /root/.ssh \
    && chmod 0700 /root/.ssh \
    && printf '%s\n' "${SSH_PUBLIC_KEY}" > /root/.ssh/authorized_keys \
    && chmod 0600 /root/.ssh/authorized_keys \
    && sed -ri 's/^#?PermitRootLogin.*/PermitRootLogin prohibit-password/' /etc/ssh/sshd_config

EXPOSE 22 80

CMD ["/usr/sbin/sshd", "-D", "-e"]
