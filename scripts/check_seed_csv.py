import csv
from pathlib import Path

for name in ['seeds/Test_Show_Data_2026.csv', 'seeds/Test_Winter_Show_2026.csv']:
    path = Path(name)
    with path.open(newline='') as f:
        reader = csv.reader(f)
        header = next(reader)
        print(name, 'header cols', len(header))
        bad = []
        for i, row in enumerate(reader, start=2):
            if len(row) != len(header):
                bad.append((i, len(row)))
                if len(bad) >= 10:
                    break
        print(name, 'bad rows', bad)
