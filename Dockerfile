# -----------------------------
# Dockerfile: SDK Manager for TX2 Flashing
# -----------------------------
FROM ubuntu:18.04

# -----------------------------
# Set noninteractive mode for apt
# -----------------------------
ENV DEBIAN_FRONTEND=noninteractive

# -----------------------------
# Install prerequisites
# -----------------------------
RUN apt-get update && apt-get install -y \
    wget \
    curl \
    gnupg2 \
    lsb-release \
    sudo \
    apt-transport-https \
    software-properties-common \
    unzip \
    dialog \
    python3 \
    python3-pip \
    libglib2.0-0 \
    libnss3 \
    libx11-6 \
    libxext6 \
    libxrender1 \
    libgtk-3-0 \
    libcanberra-gtk-module \
    libgl1-mesa-glx \
    x11-xserver-utils \
    ca-certificates \
    sudo \
    cpio \
    lbzip2 \
    xxd \
    usbutils \
    libusb-1.0-0 \
    dnsutils \
    network-manager \
    iptables \
    systemd \
    iproute2 \
    netcat \
    && rm -rf /var/lib/apt/lists/*

# -----------------------------
# Add a non-root user (recommended)
# -----------------------------
ARG USERNAME=developer
ARG USER_UID=1000
ARG USER_GID=1000

RUN groupadd --gid $USER_GID $USERNAME \
    && useradd --uid $USER_UID --gid $USER_GID -m $USERNAME \
    && echo "$USERNAME ALL=(ALL) NOPASSWD:ALL" >> /etc/sudoers

USER $USERNAME
WORKDIR /home/$USERNAME

# -----------------------------
# Copy NVIDIA SDK Manager .deb from local build context
# -----------------------------
COPY --chown=$USERNAME:$USERNAME sdkmanager_2.4.0-13235_amd64.deb /home/$USERNAME/sdkmanager_2.4.0-13235_amd64.deb

# -----------------------------
# Install SDK Manager
# -----------------------------
# RUN sudo dpkg -i sdkmanager_2.4.0-13235_amd64.deb || sudo apt-get install -f -y
RUN sudo apt-get update && sudo apt-get install -y ./sdkmanager_2.4.0-13235_amd64.deb

# -----------------------------
# Clean up
# -----------------------------
RUN rm sdkmanager_2.4.0-13235_amd64.deb

# -----------------------------
# Set entrypoint
# -----------------------------
# Start a bash shell by default
# -----------------------------
ENTRYPOINT ["/bin/bash"]
