FROM mcr.microsoft.com/devcontainers/base:bookworm

ARG TARGETARCH 

RUN apt-get update && apt-get install -y \
    build-essential \
    cmake \
    gdb \
    wget \
    curl \
    git \
    unzip \
    sudo \
    python3 \
    python3-pip \
    && apt-get clean -y && rm -rf /var/lib/apt/lists/*

USER vscode
WORKDIR /home/vscode

RUN mkdir -p /home/vscode/extension-artifacts

RUN set -eu; \
    if [ "$TARGETARCH" = "amd64" ]; then \
        wget -nv "https://open-vsx.org/api/redhat/java/linux-x64/latest/file/download" \
            -O /home/vscode/extension-artifacts/redhat-java.vsix; \
    elif [ "$TARGETARCH" = "arm64" ]; then \
        wget -nv "https://open-vsx.org/api/redhat/java/linux-arm64/latest/file/download" \
            -O /home/vscode/extension-artifacts/redhat-java.vsix; \
    else \
        echo "Unsupported architecture: $TARGETARCH"; exit 1; \
    fi


CMD [ "/bin/bash" ]
