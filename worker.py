"""Start one Ultroid foreground worker from a private Linux app directory."""

import os
import sys
from pathlib import Path

from dotenv import load_dotenv


def main():
    root = Path(__file__).resolve().parent
    os.chdir(root)
    os.umask(0o077)
    load_dotenv(root / ".env")
    required = ("API_ID", "API_HASH", "SESSION")
    missing = [key for key in required if not os.getenv(key, "").strip()]
    if missing:
        sys.exit("Missing settings: " + ", ".join(missing))
    if not os.environ["API_ID"].isdigit():
        sys.exit("API_ID must be numeric")
    if not os.getenv("LOG_CHANNEL"):
        os.environ["LOG_CHANNEL"] = "0"
    os.execl(sys.executable, sys.executable, "-m", "pyUltroid")


if __name__ == "__main__":
    main()
