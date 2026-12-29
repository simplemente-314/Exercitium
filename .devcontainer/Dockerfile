FROM haskell:9.10-slim-bookworm

# 1. Dependencias del sistema (Bookworm funciona perfecto)
RUN apt-get update && apt-get install -y --no-install-recommends \
    git curl wget ca-certificates libgmp-dev zlib1g-dev libffi-dev \
    libncurses-dev locales jq \
    && locale-gen en_US.UTF-8 \
    && rm -rf /var/lib/apt/lists/*

ENV LANG=en_US.UTF-8 LC_ALL=en_US.UTF-8

# 2. Stack ya viene instalado, solo aseguramos que esté actualizado
RUN curl -sSL https://get.haskellstack.org/ | sh -s - -f

# 3. Configuración global para que Stack use siempre --install-ghc si falta
RUN mkdir -p /root/.stack/config.d && \
    echo "install-ghc: true" > /root/.stack/config.d/install-ghc.yaml

WORKDIR /workspace
