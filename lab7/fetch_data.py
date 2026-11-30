from pathlib import Path
import hashlib
import io
import zipfile
import requests

root = Path(__file__).resolve().parents[1]
url = 'https://github.com/godleifrg/analyze-data-labs/releases/download/data-v1/dvc-store.zip'
response = requests.get(url, timeout=120)
response.raise_for_status()
archive = zipfile.ZipFile(io.BytesIO(response.content))
store = root / '.dvc-store'
for item in archive.infolist():
    if item.is_dir():
        continue
    parts = Path(item.filename).parts
    if len(parts) != 4 or parts[:2] != ('files', 'md5'):
        raise ValueError(item.filename)
    content = archive.read(item)
    digest = hashlib.md5(content).hexdigest()
    if digest != parts[2] + parts[3]:
        raise ValueError(item.filename)
    target = store.joinpath(*parts)
    target.parent.mkdir(parents=True, exist_ok=True)
    target.write_bytes(content)
print([str(p.relative_to(root)) for p in store.rglob('*') if p.is_file()])
