# mipixi-download-worker
# Minimal image for downloading models to Network Volume
# No GPU required - runs on cheapest instances

FROM ubuntu:22.04

ENV DEBIAN_FRONTEND=noninteractive

# Install download tools and SSH
RUN apt-get update && apt-get install -y --no-install-recommends \
    wget \
    curl \
    aria2 \
    openssh-server \
    ca-certificates \
    && rm -rf /var/lib/apt/lists/* \
    && mkdir /var/run/sshd \
    && echo 'root:runpod' | chpasswd \
    && sed -i 's/#PermitRootLogin prohibit-password/PermitRootLogin yes/' /etc/ssh/sshd_config \
    && sed -i 's/#PasswordAuthentication yes/PasswordAuthentication yes/' /etc/ssh/sshd_config

# SSH port
EXPOSE 22

# Start SSH on launch
CMD ["/usr/sbin/sshd", "-D"]
