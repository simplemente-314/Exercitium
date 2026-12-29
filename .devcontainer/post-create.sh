#!/bin/bash
set -e

echo "🔧 Configurando entorno Exercitium..."

# Clonar o actualizar exercitium si no existe en /workspace
if [ ! -d "/workspace/exercitium" ]; then
    git clone https://github.com/jaalonso/exercitium.git /workspace/exercitium
fi

cd /workspace/exercitium

# Verificar que Stack funciona y las deps están cacheadas
echo "📦 Verificando dependencias Stack..."
stack build --fast 2>&1 | tail -5

# Crear directorio de trabajo para tus soluciones
mkdir -p /workspace/mis-soluciones

echo ""
echo "✅ Entorno listo!"
echo "   Ejercicios: /workspace/exercitium"
echo "   Tus soluciones: /workspace/mis-soluciones"
echo "   Para compilar: cd /workspace/exercitium && stack build"
echo "   Para tests:    cd /workspace/exercitium && stack test"
echo ""
