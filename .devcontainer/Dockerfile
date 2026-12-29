FROM haskell:9.10-slim-bookworm

RUN apt-get update && apt-get install -y --no-install-recommends \
    git curl wget ca-certificates libgmp-dev zlib1g-dev libffi-dev \
    libncurses-dev locales jq \
    && locale-gen en_US.UTF-8 \
    && rm -rf /var/lib/apt/lists/*

ENV LANG=en_US.UTF-8 LC_ALL=en_US.UTF-8

# Stack ya viene preinstalado; -f fuerza actualización si se desea
RUN curl -sSL https://get.haskellstack.org/ | sh -s - -f

WORKDIR /workspace
RUN git clone https://github.com/jaalonso/exercitium.git /tmp/exercitium-cache \
    && cd /tmp/exercitium-cache \
    && stack setup \
    && stack build --dependencies-only \
    && rm -rf /tmp/exercitium-cache

RUN stack install hlint fourmolu doctest 2>/dev/null || true

WORKDIR /workspace
