ARG BASE_IMAGE=ovn/ovn-multi-node-base:latest
FROM ${BASE_IMAGE}
MAINTAINER "Numan Siddique" <numans@ovn.org>

ARG USE_OVN_RPMS=no
ARG USE_OVN_DEBS=no
ARG OVN_CFLAGS
ARG EXTRA_OPTIMIZE=no

COPY input/ /
COPY install_ovn.sh /install_ovn.sh

RUN /install_ovn.sh "$USE_OVN_RPMS" "$USE_OVN_DEBS" "$EXTRA_OPTIMIZE"

# Rely on the default way of starting each service from the ovn_cluster
# script. This is a workaround to avoid major changes on the ovn_cluster
# script and may be improved in the future.
RUN if [ "$USE_OVN_RPMS" = "yes" ] || [ "$USE_OVN_DEBS" = "yes" ] ; then \
        /usr/bin/systemctl disable ovn-central && \
        /usr/bin/systemctl disable ovn-ic-db && \
        /usr/bin/systemctl disable ovn-ic && \
        /usr/bin/systemctl disable openvswitch-switch && \
        /usr/bin/systemctl disable ovn-host ; \
    fi

VOLUME ["/var/log/openvswitch", \
"/var/lib/openvswitch", "/var/run/openvswitch", "/etc/openvswitch", \
"/var/log/ovn", "/var/lib/ovn", "/var/run/ovn", "/etc/ovn"]
