FROM nvcr.io/nvidia/l4t-cuda:11.4.19-devel

ENV DEBIAN_FRONTEND=noninteractive

RUN apt update
RUN apt install -y \
    build-essential \
    cmake \
    git \
    curl \
    sudo

ARG USERNAME=kent
ARG UID=1000
ARG GID=1000
ARG USER_UID=${UID}
ARG USER_GID=${GID}

RUN groupadd --gid ${USER_GID} $USERNAME && useradd -s /bin/bash --uid ${USER_UID} --gid ${USER_GID} -m ${USERNAME} \
  && usermod -aG sudo ${USERNAME} \
  && usermod -aG video ${USERNAME} \
  && passwd -d ${USERNAME}

RUN wget https://developer.download.nvidia.com/compute/cuda/repos/ubuntu2004/arm64/cuda-ubuntu2004.pin
RUN mv cuda-ubuntu2004.pin /etc/apt/preferences.d/cuda-repository-pin-600
RUN wget https://developer.download.nvidia.com/compute/cuda/12.2.2/local_installers/cuda-tegra-repo-ubuntu2004-12-2-local_12.2.2-1_arm64.deb
RUN dpkg -i cuda-tegra-repo-ubuntu2004-12-2-local_12.2.2-1_arm64.deb
RUN cp /var/cuda-tegra-repo-ubuntu2004-12-2-local/cuda-*-keyring.gpg /usr/share/keyrings/
RUN apt-get update
RUN apt install aptitude -y
USER ${USERNAME}
