from pathlib import Path
import ast
import nbformat

root = Path(__file__).resolve().parents[1]
errors = []
count = 0
for path in root.rglob('*.ipynb'):
    count += 1
    try:
        notebook = nbformat.read(path, as_version=4)
        for index, cell in enumerate(notebook.cells):
            if cell.cell_type == 'code' and cell.source.strip():
                ast.parse(cell.source)
    except Exception as exc:
        errors.append(f"{path.relative_to(root)}: {exc}")

print(f"Validated {count} notebooks")
if errors:
    print("\n".join(errors))
    raise SystemExit(1)
print("All notebook code cells are syntactically valid.")
