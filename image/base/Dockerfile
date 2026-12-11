#
# Base image with systemd and the dependencies for offline OVN builds.
#
# The standard name for this image is ovn/ovn-multi-node-base
#

ARG OS_IMAGE
FROM $OS_IMAGE

ARG OS_BASE
ARG INSTALL_UTILS_FROM_SOURCES=no

# Fix 'WARNING: terminal is not fully functional' when TERM=dumb
ENV TERM=xterm

VOLUME ["/run", "/tmp"]

STOPSIGNAL SIGRTMIN+3

COPY install_${OS_BASE}_pkg.sh /install_pkg.sh
# Install the pip dependencies directly from OVN main.  This should keep us
# up to date and won't require us to chase any changes.
RUN /install_pkg.sh && \
    PIP_BREAK_SYSTEM_PACKAGES=1 python3 -m pip install --no-cache-dir \
        setuptools wheel \
        -r https://raw.githubusercontent.com/ovn-org/ovn/main/utilities/containers/py-requirements.txt

COPY install_utils_from_sources.sh /install_utils_from_sources.sh
RUN /install_utils_from_sources.sh "$INSTALL_UTILS_FROM_SOURCES"

RUN mkdir -p /usr/local/bin

CMD ["/usr/sbin/init"]
