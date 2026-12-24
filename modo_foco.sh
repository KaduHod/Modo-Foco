
#!/bin/bash

if cmp -s /etc/hosts /etc/hosts.restritivo; then
    sudo cp /etc/hosts.padrao /etc/hosts || exit 1
    echo "🔓 Modo foco DESATIVADO"
elif cmp -s /etc/hosts /etc/hosts.padrao; then
    sudo cp /etc/hosts.restritivo /etc/hosts || exit 1
    echo "🔒 Modo foco ATIVADO"
else
    echo "⚠<fe0f> O arquivo hosts foi modificado manualmente."
    exit 1
fi

if command -v resolvectl >/dev/null 2>&1; then
    sudo resolvectl flush-caches
fi
