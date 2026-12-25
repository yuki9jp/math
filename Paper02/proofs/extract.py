from pathlib import Path
import re,hashlib,json
r=Path('PFinite')
h=json.loads(Path('hashes.json').read_text())
with open('data.txt','w') as o:
 for p in sorted(r.glob('S?_*.lean')):
  assert h[str(p)]==hashlib.sha256(p.read_bytes()).hexdigest()
  for a,b in re.findall(r'Covered \[([0-9, ]+)\] := by\n  apply certify _ \[([0-9, ]+)\]',p.read_text()):
   print(a.replace(',','')+':'+b.replace(',',''),file=o)
