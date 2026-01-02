FROM davidmatthews/handbrake-presets

ENV DEBIAN_FRONTEND=noninteractive

# Base dependencies
RUN apt-get update && \
    apt-get install -y --no-install-recommends \
        ca-certificates \
        curl \
        wget \
        unzip \
        gnupg \
        lsb-release \
        python3 \
        python3-pip \
        jq && \
    rm -rf /var/lib/apt/lists/*

# MKVToolNix installation
RUN mkdir -p /etc/apt/keyrings && \
    wget -O /etc/apt/keyrings/gpg-pub-moritzbunkus.gpg \
         https://mkvtoolnix.download/gpg-pub-moritzbunkus.gpg && \
    echo "deb [arch=amd64,arm64 signed-by=/etc/apt/keyrings/gpg-pub-moritzbunkus.gpg] https://mkvtoolnix.download/ubuntu/ noble main" \
         > /etc/apt/sources.list.d/mkvtoolnix.list && \
    echo "deb-src [arch=amd64,arm64 signed-by=/etc/apt/keyrings/gpg-pub-moritzbunkus.gpg] https://mkvtoolnix.download/ubuntu/ noble main" \
         >> /etc/apt/sources.list.d/mkvtoolnix.list && \
    apt-get update && \
    apt-get install -y --no-install-recommends mkvtoolnix && \
    rm -rf /var/lib/apt/lists/*
RUN mkvmerge --version

# Rclone installation
RUN curl https://rclone.org/install.sh | bash
RUN rclone --version

WORKDIR /work
CMD ["bash"]