#!/usr/bin/env bash
set -euo pipefail
cd "$HOME"
arch=$(dpkg --print-architecture)
case "$arch" in
amd64) id=18087930551; digest=03123f2b1b46b7935407a445800917bfd8f5e6434f4156fc358c582a791316d5;;
arm64) id=18085944460; digest=1f569a23ee1a14ec863d9ccb3336fa62d7e23fc88c1d5b7ebee9f413f8f2a06b;;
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
test "$(dpkg-deb -f "$base.deb" Version)" = 0.2.0-1
chmod 755 "$tmp"
sudo apt install "./$base.deb"
