FROM haskell:9.8.4-slim

# Dependencias del sistema necesarias para paquetes Haskell comunes
RUN apt-get update && apt-get install -y --no-install-recommends \
    git curl wget ca-certificates libgmp-dev zlib1g-dev libffi-dev \
    libncurses5-dev locales jq \
    && locale-gen en_US.UTF-8 \
    && rm -rf /var/lib/apt/lists/*

ENV LANG=en_US.UTF-8 LC_ALL=en_US.UTF-8

# Instalar Stack (la versión compatible con exercitium)
RUN curl -sSL https://get.haskellstack.org/ | sh

# Pre-cache: clonar exercitium y resolver dependencias durante el build
# Esto evita que cada Codespace tarde 10+ minutos en descargar paquetes
WORKDIR /workspace
RUN git clone https://github.com/jaalonso/exercitium.git /tmp/exercitium-cache \
    && cd /tmp/exercitium-cache \
    && stack setup \
    && stack build --dependencies-only \
    && rm -rf /tmp/exercitium-cache

# Herramientas útiles para el agente
RUN stack install hlint fourmolu doctest 2>/dev/null || true

WORKDIR /workspace
