FROM jenkins/jenkins:2.570-jdk21
USER root

ENV PIP_BREAK_SYSTEM_PACKAGES=1

RUN apt-get update && \
    apt-get install -y --no-install-recommends docker-cli python3 python3-pip openssh-client && \
    pip install --no-cache-dir esptool && \
    rm -rf /var/lib/apt/lists/*

ENTRYPOINT ["/usr/local/bin/jenkins.sh"]