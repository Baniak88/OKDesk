#!/usr/bin/env bash
set -euo pipefail
cd "$HOME"
arch=$(dpkg --print-architecture)
case "$arch" in
amd64) id=18083897016; digest=1914e8cb3de0bde65a227f48420718eecf908cfbb899d0a3e267bf57b14eb0a5;;
*) echo "Unsupported architecture: $arch"; exit 1;;
esac
base="OKDesk-Chromebook-$arch"
tmp=$(mktemp -d)
trap 'rm -rf "$tmp"' EXIT
cd "$tmp"
export base id digest
python3 - <<'PY'
from pathlib import Path
import hashlib,os,urllib.request,zipfile
base=os.environ['base']
def valid(path):
 return path.is_file() and path.stat().st_size < 100000000 and hashlib.sha256(path.read_bytes()).hexdigest()==os.environ['digest']
roots=[Path.home(),Path.home()/'Downloads',Path('/mnt/chromeos/MyFiles/Downloads')]
archive=next((f for d in roots for f in d.glob(base+'*.zip') if valid(f)),None)
if not archive:
 archive=Path('download.zip')
 print('Pobieranie paczki z GitHub Actions przez nightly.link...',flush=True)
 try:
  urllib.request.urlretrieve('https://nightly.link/Baniak88/OKDesk/actions/artifacts/'+os.environ['id']+'.zip',archive)
  if not valid(archive): raise ValueError('SHA-256')
 except Exception as ex:
  raise SystemExit(f'{ex}. Pobierz ZIP z GitHub, przenieś go do Plików systemu Linux i uruchom skrypt ponownie.')
with zipfile.ZipFile(archive) as z:
 for suffix in ('.deb','.deb.sha256'):
  name=base+suffix
  Path(name).write_bytes(z.read(name))
PY
sha256sum -c "$base.deb.sha256"
test "$(dpkg-deb -f "$base.deb" Package)" = okdesk
test "$(dpkg-deb -f "$base.deb" Architecture)" = "$arch"
chmod 755 "$tmp"
sudo apt install "./$base.deb"
