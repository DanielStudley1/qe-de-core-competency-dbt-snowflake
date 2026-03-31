from pathlib import Path
import csv

out_path = Path('scripts/seed_debug.out')
with out_path.open('w', encoding='utf-8') as out:
    for name in ['seeds/Test_Show_Data_2026.csv', 'seeds/Test_Winter_Show_2026.csv']:
        path = Path(name)
        out.write(f'FILE={name}\n')
        data = path.read_bytes()
        out.write(f'BYTES={len(data)}\n')
        out.write(f'START_BYTES={data[:64]!r}\n')
        out.write(f'HEADER_RAW={data.splitlines()[0]!r}\n')
        with path.open(newline='') as f:
            for i in range(3):
                line = f.readline()
                out.write(f'LINE{i+1}={line!r}\n')
        with path.open(newline='') as f:
            reader = csv.reader(f)
            header = next(reader)
            out.write(f'HEADER_PARSED={header}\n')
            out.write(f'HEADER_COLS={len(header)}\n')
            for i, row in enumerate(reader, start=2):
                if i > 5:
                    break
                out.write(f'ROW{i}_COLS={len(row)} ROW={row}\n')
        out.write('\n')
