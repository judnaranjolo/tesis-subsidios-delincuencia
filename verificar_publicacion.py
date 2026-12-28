"""Comprueba la integridad de la edición; no ejecuta los scripts históricos."""
import hashlib
import json
import re
from pathlib import Path

ROOT = Path(__file__).resolve().parent
manifest = json.loads((ROOT / 'docs/MANIFIESTO.json').read_text(encoding='utf8'))
expected = {m['archivo'] for m in manifest}
actual = {p.relative_to(ROOT).as_posix() for p in (ROOT / 'codigo').rglob('*') if p.is_file()}
assert actual == expected, 'El inventario de código cambió'
for m in manifest:
    p = ROOT / m['archivo']
    assert hashlib.sha256(p.read_bytes()).hexdigest() == m['sha256'], p
    text = p.read_text(encoding='utf8')
    source = '\n'.join(''.join(c['source']) for c in json.loads(text)['cells']) if p.suffix == '.ipynb' else text
    assert not re.search(r'(?<![A-Za-z])[A-Za-z]:[\\/]', source), p
    assert not re.search(r'(?i)(?:gh[pousr]_[a-z0-9]{20,}|-----BEGIN .*PRIVATE KEY)', text), p
    if p.suffix == '.ipynb':
        nb = json.loads(text)
        assert set(nb) == {'cells', 'metadata', 'nbformat', 'nbformat_minor'}, p
        for c in nb['cells']:
            assert not c.get('attachments') and not c.get('metadata'), p
            if c['cell_type'] == 'code':
                assert c['outputs'] == [] and c['execution_count'] is None, p
        assert 'raise RuntimeError' in ''.join(nb['cells'][1]['source']), p
for p in ROOT.rglob('*'):
    if '.git' in p.parts or '__pycache__' in p.parts:
        continue
    assert p.suffix.lower() not in {'.dta','.csv','.xlsx','.xls','.pkl','.shp','.dbf','.gpkg','.sav','.rds'}, p
print(f'OK: {len(manifest)} archivos de código; inventario, huellas y notebooks verificados.')
