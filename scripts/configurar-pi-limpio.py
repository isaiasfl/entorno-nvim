#!/usr/bin/env python3
"""Activa el arranque limpio de Pi sin alterar el resto de su configuración."""
import json
import os
from pathlib import Path
import shutil
import sys
import tempfile
from datetime import datetime


def main():
    directory = Path(os.environ.get("PI_CODING_AGENT_DIR") or Path.home() / ".pi" / "agent")
    settings = directory / "settings.json"
    if settings.is_symlink():
        raise ValueError("settings.json es un enlace; revísalo manualmente")
    if settings.exists():
        with settings.open(encoding="utf-8") as source:
            data = json.load(source)
        if not isinstance(data, dict):
            raise ValueError("settings.json debe contener un objeto JSON")
        if data.get("quietStartup") is True:
            print("Pi ya tiene activado el arranque limpio.")
            return
    else:
        data = {}
    directory.mkdir(mode=0o700, parents=True, exist_ok=True)
    if settings.exists():
        stamp = datetime.now().strftime("%Y%m%d-%H%M%S-%f")
        backup = directory / ("settings.json.antes-arranque-limpio-" + stamp)
        shutil.copy2(settings, backup)
        print("Copia de seguridad:", backup)
    data["quietStartup"] = True
    temporary = None
    try:
        with tempfile.NamedTemporaryFile(mode="w", encoding="utf-8", dir=directory,
                                         prefix=".settings-pi-", delete=False) as target:
            temporary = Path(target.name)
            json.dump(data, target, ensure_ascii=False, indent=2)
            target.write("\n")
        if settings.exists():
            os.chmod(temporary, settings.stat().st_mode & 0o777)
        os.replace(temporary, settings)
    finally:
        if temporary is not None and temporary.exists():
            temporary.unlink()
    print("Arranque limpio activado. Cierra Pi y vuelve a seleccionarlo.")


if __name__ == "__main__":
    try:
        main()
    except (OSError, ValueError, json.JSONDecodeError) as error:
        print("No se ha podido configurar Pi:", error, file=sys.stderr)
        sys.exit(1)
