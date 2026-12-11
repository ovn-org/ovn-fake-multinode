#!/bin/bash -xe

dnf -y install systemd

systemctl mask \
	auditd.service \
	console-getty.service \
	dev-hugepages.mount \
	dnf-makecache.service \
	getty.target \
	lvm2-lvmetad.service \
	sys-fs-fuse-connections.mount \
	systemd-logind.service \
	systemd-remount-fs.service \
	systemd-udev-hwdb-update.service \
	systemd-udevd.service \
	systemd-vconsole-setup.service

dnf install -y --skip-broken \
  autoconf \
  automake \
  conntrack-tools \
  dnf-utils \
  file \
  fping \
  frr \
  gcc \
  gettext-devel \
  git \
  glibc-langpack-en \
  hostname \
  iproute \
  iputils \
  iptables \
  js-d3-flame-graph \
  libcap-devel \
  libreswan \
  libtool \
  libxslt \
  lksctp-tools-devel \
  make \
  meson \
  net-tools \
  ninja-build \
  nmap \
  openssh-clients \
  openssh-server \
  openssl \
  openssl-devel \
  perf \
  pkgconf-pkg-config \
  procps-ng \
  python3 \
  python3-devel \
  python3-pip \
  python3-psutil \
  python3-pyroute2 \
  python3-six \
  python3-sortedcontainers \
  tcpdump \
  unbound-devel \
  uuid \
  which  \
  initscripts
