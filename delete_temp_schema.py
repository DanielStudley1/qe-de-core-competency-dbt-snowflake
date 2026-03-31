from pathlib import Path
path = Path('models/silver/_silver_schema_fixed.yml')
print('exists before', path.exists())
if path.exists():
    path.unlink()
print('exists after', path.exists())
print('files:', [p.name for p in sorted(Path('models/silver').glob('*_silver_schema*.yml'))])
