import sys
import time
from pathlib import Path

HEARTBEAT_FILE = Path("/tmp/worker_heartbeat")
MAX_HEARTBEAT_AGE_SECONDS = 5 * 60


if __name__ == "__main__":
    if not HEARTBEAT_FILE.exists():
        print("Worker heartbeat is missing.", file=sys.stderr)
        raise SystemExit(1)

    heartbeat_age = time.time() - HEARTBEAT_FILE.stat().st_mtime
    if heartbeat_age > MAX_HEARTBEAT_AGE_SECONDS:
        print(
            f"Worker heartbeat is stale ({heartbeat_age:.0f}s old).",
            file=sys.stderr,
        )
        raise SystemExit(1)