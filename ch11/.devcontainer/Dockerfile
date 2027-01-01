FROM espressif/idf:v6.0

ENV LC_ALL=C.UTF-8
ENV LANG=C.UTF-8

RUN apt-get update -y && apt-get install udev tree vim-tiny -y

RUN echo "source /opt/esp/idf/export.sh > /dev/null 2>&1" >> ~/.bashrc
RUN echo "set -o vi" >> ~/.bashrc

RUN curl -L https://wokwi.com/ci/install.sh | sh
RUN bash -c "source /opt/esp/idf/export.sh && pip install --upgrade pip && pip install robotframework git-cliff"

ARG OPENCODE_VERSION=2.6.7
RUN curl -fsSL https://opencode.ai/v2/install | bash -s -- --version "${OPENCODE_VERSION}" --no-modify-path
ENV PATH="/root/.opencode/bin:${PATH}"

ARG NODE_VERSION=26.15.1
RUN curl -fsSL "https://nodejs.org/dist/v${NODE_VERSION}/node-v${NODE_VERSION}-linux-x64.tar.gz" \
    | tar -xzf - -C /usr/local --strip-components=1

ENTRYPOINT [ "/opt/esp/entrypoint.sh" ]

CMD ["/bin/bash", "-c"]