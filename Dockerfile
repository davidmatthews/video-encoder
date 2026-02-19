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

# ab-av1 installation
# Install dependencies for building ab-av1
RUN apt-get update && \
    apt-get install -y --no-install-recommends \
        build-essential \
        curl \
        git \
        pkg-config \
        libssl-dev \
        cmake \
        ffmpeg \
        ca-certificates && \
    rm -rf /var/lib/apt/lists/*

# Install Rust (stable)
RUN curl https://sh.rustup.rs -sSf | sh -s -- -y
ENV PATH="/root/.cargo/bin:${PATH}"

# Clone ab-av1 and build
RUN AB_AV1_VERSION=$(curl -s https://api.github.com/repos/alexheretic/ab-av1/releases/latest | jq -r .tag_name) && \
    git clone --branch ${AB_AV1_VERSION} --depth 1 https://github.com/alexheretic/ab-av1.git /tmp/ab-av1 && \
    cd /tmp/ab-av1 && \
    cargo build --release && \
    cp target/release/ab-av1 /usr/local/bin/ && \
    rm -rf /tmp/ab-av1

RUN ab-av1 --version

# Create a non-root user
RUN useradd -m encoder

COPY app /app
RUN chmod +x /app/*.sh

# Set ephemeral working directory
WORKDIR /tmp

USER encoder

ENTRYPOINT ["/app/entrypoint.sh"]