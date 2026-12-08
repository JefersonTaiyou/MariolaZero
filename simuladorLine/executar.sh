#!/bin/bash

# Abre o simulador (aceita as mesmas opções do simulador.py).

RAIZ="$(cd "$(dirname "$0")" && pwd)"

# Procura o ambiente virtual do projeto
if [ -f "$RAIZ/.venv/bin/python" ]; then
    PY="$RAIZ/.venv/bin/python"
else
    PY="python3"
fi

# Executa o simulador e repassa os argumentos
"$PY" "$RAIZ/simulador.py" "$@"

# Mantém o terminal aberto se ocorrer erro
if [ $? -ne 0 ]; then
    echo "O simulador apresentou um erro."
    read -p "Pressione ENTER para sair..."
fi

