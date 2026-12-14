"""Check data formats and reject common personal data in tracked files."""
import json
from pathlib import Path
import re
import subprocess

root = Path(__file__).resolve().parents[1]
files = subprocess.check_output(["git", "ls-files", "-z"], cwd=root).decode().split("\0")
sensitive = re.compile(
    r"/Users/(?!\$)[\w.-]+|\bbx_[a-z0-9]{6,}|\b(?:gh[pousr]_|github_pat_|sk-)[\w-]{12,}"
    r"|-----BEGIN [A-Z ]*PRIVATE KEY|://[^/\s]+:[^/\s]+@|\b[\w.+-]+@[\w.-]+\.[a-z]{2,}\b"
    r"|\b(?:10\.\d{1,3}|192\.168)\.\d{1,3}\.\d{1,3}\b", re.I
)
for file in filter(None, files):
    path = root / file
    if path.is_symlink():
        raise SystemExit(f"Review symlink in {file}")
    data = path.read_text()
    if path.suffix == ".json":
        json.loads(data)
    for i, line in enumerate(data.splitlines(), 1):
        if sensitive.search(line):
            raise SystemExit(f"Review possible personal data in {file}, line {i}")
for file in root.glob("Brewfile*"):
    subprocess.run(["ruby", "-c", str(file)], check=True)
for target in ("npm", "vscode"):
    subprocess.run(["python3", str(root / "scripts/restore.py"), target, "--dry-run"],
                   stdout=subprocess.DEVNULL, check=True)
print("Checked tracked files, package lists and restore previews.")
