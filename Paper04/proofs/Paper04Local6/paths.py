"""Read project paths only. Run inside the project."""
from pathlib import Path
import json
root=Path.cwd()
packages=root/'.lake/packages'
lib=Path('.lake/build/lib/lean')
dirs=[root/lib]
if packages.is_dir():
    dirs.extend(p/lib for p in sorted(packages.iterdir()) if p.is_dir())
paths=[str(x) for x in dirs if x.is_dir()]
sig=packages/'batteries'/lib/'Batteries/Data/List/Basic.ir.sig'
state='missing' if not sig.is_file() else 'empty' if sig.stat().st_size==0 else 'present'
print(json.dumps(dict(paths=paths,mathlib=any((Path(x)/'Mathlib.olean').is_file() for x in paths),sig=state)))
