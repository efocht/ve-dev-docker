FROM rockylinux:8.9

# rocky linux 8.10 is not available as docker image, so let's upgrade

RUN dnf -y upgrade --releasever=8.10 && \
    dnf -y update && \
    dnf -y install epel-release && \
    dnf -y install wget git sudo make gcc gcc-c++ flex bison \
      autoconf automake libtool unzip zip tar gzip glibc-devel.i686 \
      glibc-devel libstdc++-devel numactl-devel \
      numactl.x86_64 which vim procps-ng keychain && \
      dnf clean all; rm -rf /var/cache/yum/*;

# Install NEC SX-Aurora Tsubasa development environment
RUN     dnf -y install https://sxauroratsubasa.sakura.ne.jp/repos/TSUBASA-soft-release-ve1-3.0-1.noarch.rpm; \
        TSUBASA_GROUPS="nec-sdk-devel nec-mpi-devel"; \
        /opt/nec/ve/sbin/TSUBASA-groups-remark.sh $TSUBASA_GROUPS; \
        dnf -y group install $TSUBASA_GROUPS; \
        dnf -y install veoffload-veda-devel veoffload-veda libsysve-devel libgcc-ve-static \
            automake-ve procps-ng-ve strace-ve gdb-ve veosctl util-linux-ve sysstat-ve; \
        dnf clean all; rm -rf /var/cache/yum/*; rm -rf /tmp/* /var/tmp/*;

ADD   ve-env.sh /etc/profile.d/ve_env.sh

#ENV         LOG4C_RCPATH=/etc/opt/nec/ve/veos
CMD          ["/bin/bash"]
 