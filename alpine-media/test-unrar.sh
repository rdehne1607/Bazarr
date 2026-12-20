#!/bin/bash
# Run without network or write access to the application directory.
set -euo pipefail
image=${1:-localhost/bazarr:media-alpine}
podman run --rm -i --network=none --cap-drop=all --security-opt=no-new-privileges \
    --read-only --entrypoint /app/venv/bin/python \
    -e PYTHONPATH=/app/Bazarr/libs:/app/Bazarr/bazarr "$image" - <<'PY'
import os
import subprocess
import zlib
import rarfile
from utilities.binaries import get_binary

assert os.getuid() == 1000
exe = get_binary("unrar")
assert exe == "/usr/local/bin/unrar", exe
rarfile.UNRAR_TOOL = exe
rarfile.tool_setup(unrar=True, unar=False, bsdtar=False, sevenzip=False, force=True)
fixture = "Bazarr/tests/subliminal_patch/data/archive_2.rar"
subprocess.run([exe, "t", "-idq", fixture], check=True)
with rarfile.RarFile(fixture) as archive:
    subtitles = [f for f in archive.infolist() if f.filename.endswith(".srt")]
    assert len(subtitles) == 7
    for item in subtitles:
        data = archive.read(item)
        assert len(data) == item.file_size and b"-->" in data
        assert zlib.crc32(data) == item.CRC
print("Offline UnRAR test passed for all seven subtitles")
PY
