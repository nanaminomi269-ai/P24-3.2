from pathlib import Path
from collections import Counter
root=Path("assets")
files=[p for p in root.rglob("*") if p.is_file()] if root.exists() else []
hashes={}
for p in files:
    data=p.read_bytes(); hashes.setdefault(hash(data),[]).append(str(p))
for group in hashes.values():
    if len(group)>1: print("DUPLICATE:", *group)
for p in files:
    if p.stat().st_size>500*1024: print("TOO LARGE:",p,p.stat().st_size)
