ARG UBUNTU_VERSION=22.04

FROM ubuntu:$UBUNTU_VERSION

# Again here as it is consumed by the above FROM statement
ARG UBUNTU_VERSION=22.04

# Update the system
RUN apt-get update && \
    DEBIAN_FRONTEND=noninteractive apt-get dist-upgrade -y

# Disable interactive package configuration
RUN echo 'debconf debconf/frontend select Noninteractive' | debconf-set-selections

# Install base tools
RUN apt-get update && \
    apt-get install --no-install-recommends -y \
                    ca-certificates \
                    lsb-release \
                    sudo \
                    less \
                    htop \
                    nano

# Install components as found in /Dockerfile
RUN apt-get update && \
    apt-get install --no-install-recommends -y \
                    autoconf \
                    build-essential \
                    cmake \
                    curl \
                    xvfb \
                    eglexternalplatform-dev \
                    extra-cmake-modules \
                    file \
                    git \
                    gstreamer1.0-plugins-bad \
                    gstreamer1.0-libav \
                    libcairo2-dev \
                    libcurl4-openssl-dev \
                    libdbus-1-dev \
                    libglew-dev \
                    libglu1-mesa-dev \
                    libglu1-mesa-dev \
                    libgstreamer1.0-dev \
                    libgstreamerd-3-dev \
                    libgstreamer-plugins-base1.0-dev \
                    libgstreamer-plugins-good1.0-dev \
                    libgtk-3-dev \
                    libgtk-3-dev \
                    libosmesa6-dev \
                    libsecret-1-dev \
                    libsoup2.4-dev \
                    libssl3 \
                    libssl-dev \
                    libudev-dev \
                    libwayland-dev \
                    libxkbcommon-dev \
                    locales \
                    locales-all \
                    m4 \
                    pkgconf \
                    sudo \
                    wayland-protocols \
                    libwebkit2gtk-4.1-dev \
                    wget

# Change your locale here if you want.  See the output
# of `locale -a` to pick the correct string formatting.
ENV LC_ALL=en_US.utf8
RUN locale-gen $LC_ALL

# Install additional tools
RUN apt-get update && \
    DEBIAN_FRONTEND=noninteractive \
    apt-get install --no-install-recommends -y \
                    ccache

# Install tools for debugging and testing
RUN apt-get update && \
    DEBIAN_FRONTEND=noninteractive \
    apt-get install --no-install-recommends -y \
                    strace \
                    ltrace \
                    gdb

# Setup ccache
RUN /usr/sbin/update-ccache-symlinks

# Setup history search using Page-Up/Page-Down
RUN sed -i -E 's/# (.* history-search-.*)/\1/g' /etc/inputrc

# Ubuntu 24 Docker Image now come with default standard user "ubuntu"
# It might conflict with your mapped user, remove if user ubuntu exist
RUN if id "ubuntu" >/dev/null 2>&1; then userdel -r ubuntu; fi

# Create the 'dev' user
ARG USERNAME=dev
ARG USER_UID=1000
ARG USER_GID=$USER_UID

RUN groupadd --gid $USER_GID $USERNAME \
    && useradd --uid $USER_UID --gid $USER_GID -m $USERNAME \
    && echo $USERNAME ALL=\(root\) NOPASSWD:ALL > /etc/sudoers.d/$USERNAME \
    && chmod 0440 /etc/sudoers.d/$USERNAME

# Persist bash history
RUN SNIPPET="export PROMPT_COMMAND='history -a' && export HISTFILE=/command_history/.bash_history" \
    && mkdir /command_history \
    && touch /command_history/.bash_history \
    && chown -R $USERNAME /command_history \
    && echo "$SNIPPET" >> "/home/$USERNAME/.bashrc"

# Allow password-less sudo for ALL users
RUN echo "ALL ALL=(ALL) NOPASSWD:ALL" > /etc/sudoers.d/999-passwordless
RUN chmod 440 /etc/sudoers.d/999-passwordless

# Use the 'dev' user in this container
USER $USERNAME
ENV USER=$USERNAME

# Set this so that Bambu Studio doesn't complain about
# the CA cert path on every startup
ENV SSL_CERT_FILE=/etc/ssl/certs/ca-certificates.crt
