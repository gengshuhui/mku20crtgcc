FROM ubuntu:22.04

ENV DEBIAN_FRONTEND=noninteractive

RUN apt-get update && apt-get install -y \
    gcc g++ gperf bison flex texinfo help2man make \
    libncurses5-dev python3-dev autoconf automake \
    libtool libtool-bin gawk wget rsync meson ninja-build \
    xz-utils unzip patch ca-certificates file zlib1g-dev \
    && rm -rf /var/lib/apt/lists/*

RUN useradd -m -s /bin/bash ctng

COPY --chown=ctng:ctng entrypoint.sh /home/ctng/entrypoint.sh
RUN chmod +x /home/ctng/entrypoint.sh

USER ctng
WORKDIR /home/ctng

ENTRYPOINT ["/home/ctng/entrypoint.sh"]
