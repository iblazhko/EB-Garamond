FROM debian:trixie-slim AS base
RUN apt-get update && \
    apt-get install -y git make python3-fontforge ttfautohint

FROM base AS build
RUN useradd -m -s /bin/bash garamond && \
    mkdir -p /eb-garamond && \
    chown garamond:garamond /eb-garamond

VOLUME /eb-garamond
USER garamond
WORKDIR /eb-garamond
RUN git config --global --add safe.directory /eb-garamond
ENTRYPOINT ["sh", "-c", "make clean && make"]
