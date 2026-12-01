#!/bin/zsh
set -eu
cd -- "${0:A:h}"

if [[ ! -f index.html || ! -f index.pck || ! -f index.wasm.gz ]]; then
    print -u2 '请先完整解压试玩包，再从解压后的文件夹打开此文件。'
    exit 1
fi

if ! command -v python3 >/dev/null; then
    print -u2 '此 Mac 需要 Python 3 才能启动本地试玩。'
    exit 1
fi

exec python3 -u - "$@" <<'PY'
from http.server import SimpleHTTPRequestHandler, ThreadingHTTPServer
import subprocess
import sys

with ThreadingHTTPServer(("127.0.0.1", 0), SimpleHTTPRequestHandler) as server:
    url = f"http://127.0.0.1:{server.server_port}/"
    print(f"试玩地址 {url}", flush=True)
    print("试玩时请保持这个窗口打开。按 Control+C 可结束。", flush=True)
    if "--no-open" not in sys.argv[1:]:
        subprocess.run(["open", url], check=False)
    try:
        server.serve_forever()
    except KeyboardInterrupt:
        pass
PY
