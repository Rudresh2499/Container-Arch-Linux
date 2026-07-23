# escape=`

ARG BASE_IMAGE=archlinux/archlinux:base-20260627.0.549405
FROM ${BASE_IMAGE}

RUN pacman -Sy --noconfirm clang `
    cmake `
    curl `
    gcc `
    git `
    grep `
    graphviz `
    ninja `
    openssh `
    openssl `
    perf `
    python `
    python-pip `
    sudo `
    shadow `
    vi
    
WORKDIR /usr/local/bin

ARG CONTAINER_USER
RUN --mount=type=secret,id=USER_PASSWORD `
    sudo sed -i 's/^# %wheel ALL=(ALL:ALL) ALL/%wheel ALL=(ALL:ALL) ALL/' /etc/sudoers && `
    sudo useradd -m ${CONTAINER_USER} && `
    sudo echo "${CONTAINER_USER}:$(cat /run/secrets/USER_PASSWORD)" | sudo chpasswd && `
    sudo usermod -aG wheel ${CONTAINER_USER} && `
    ssh-keygen -A

RUN sudo pip install conan --break-system-packages

EXPOSE 22

ENTRYPOINT [ "/usr/sbin/sshd", "-D" ]