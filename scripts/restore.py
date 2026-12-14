"""Opt-in global tools only. Never reads npm settings or editor auth data."""
import argparse
import json
from pathlib import Path
import shlex
import shutil
import subprocess

ROOT = Path(__file__).resolve().parents[1]


def commands(target):
    if target == "vscode":
        extensions = json.loads((ROOT / "config/vscode/extensions.json").read_text())
        for name in extensions:
            yield ["code", "--install-extension", name]
    else:
        tools = json.loads((ROOT / "inventory/npm.json").read_text())["Homebrew"]
        for name in ("@expo/ngrok", "eas-cli", "netlify-cli"):
            yield ["npm", "install", "--global", f"{name}@{tools[name]}"]


if __name__ == "__main__":
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("target", choices=("vscode", "npm"))
    parser.add_argument("--dry-run", action="store_true")
    options = parser.parse_args()
    for command in commands(options.target):
        print(shlex.join(command), flush=True)
        if not options.dry_run:
            if not shutil.which(command[0]):
                raise SystemExit(f"Install {command[0]} and put it on PATH first.")
            subprocess.run(command, check=True)
