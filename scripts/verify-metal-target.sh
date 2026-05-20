#! /usr/bin/env bash
#
# Verifica o target minimo de iOS embarcado em SGMetalShader_iOS.h.
# Util apos rodar scripts/make-xcframework.sh: confirma que o metallib
# nao ficou travado na versao do SDK da maquina de build.
#
# Uso: sh scripts/verify-metal-target.sh [versao-minima-esperada]
#   Ex.: sh scripts/verify-metal-target.sh 17.0
# Sem argumento, apenas imprime os targets encontrados.

set -e

PROJECT_DIR=$(cd "$(dirname "$0")/.." && pwd)
HEADER="$PROJECT_DIR/SGPlayer/Classes/Core/SGMetal/SGMetalShader_iOS.h"
EXPECTED="${1:-}"

if [ ! -f "$HEADER" ]; then
    echo "ERROR: nao encontrado: $HEADER"
    exit 1
fi

HEADER="$HEADER" EXPECTED="$EXPECTED" python3 - <<'EOF'
import os, re, sys

header = os.environ["HEADER"]
expected = os.environ.get("EXPECTED", "").strip()
src = open(header).read()

blocks = list(re.finditer(r'metallib\[\]\s*=\s*\{(.*?)\};', src, re.S))
if not blocks:
    print("ERROR: nenhum array metallib[] encontrado no header")
    sys.exit(1)

fail = False
for i, m in enumerate(blocks):
    data = bytes(int(x) for x in re.findall(r'\d+', m.group(1)))
    tgt = re.findall(rb'apple-ios[0-9A-Za-z.\-]*', data)
    label = "simulador" if i == 0 else "device   "
    if not tgt:
        print(f"{label}: target NAO ENCONTRADO")
        fail = True
        continue
    target = tgt[0].decode()
    line = f"{label}: {len(data):>6} bytes | target = {target}"
    if expected:
        ver = re.search(r'apple-ios([0-9.]+)', target)
        ok = ver and tuple(map(int, ver.group(1).split('.'))) <= tuple(
            map(int, (expected.split('.') + ['0', '0'])[:3]))
        line += "  [OK]" if ok else f"  [FALHA: esperado <= {expected}]"
        if not ok:
            fail = True
    print(line)

sys.exit(1 if fail else 0)
EOF
