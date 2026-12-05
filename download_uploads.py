"""Download private CRM uploads using your own verified manager account."""
import getpass
import hashlib
import json
from pathlib import Path
import sys
import urllib.error
import urllib.parse
import urllib.request

SITE = "https://lingo-sales-desk.jonexr3.chatgpt.site"
AUTH = "https://wdpnznfldeuldyfvzcla.supabase.co"
PUBLIC_KEY = "sb_publishable_FRqxj6BTwtvHogxK-imTNA_3keP9pGR"

def main():
    root = Path(__file__).resolve().parent
    manifest = json.loads((root / "manifest.json").read_text(encoding="utf-8"))
    email = input("Manager email: ").strip()
    password = getpass.getpass("Password (hidden): ")
    request = urllib.request.Request(
        AUTH + "/auth/v1/token?grant_type=password",
        data=json.dumps({"email": email, "password": password}).encode(),
        headers={"apikey": PUBLIC_KEY, "Content-Type": "application/json"},
        method="POST",
    )
    try:
        with urllib.request.urlopen(request, timeout=60) as response:
            token = json.load(response)["access_token"]
    except urllib.error.HTTPError as error:
        raise RuntimeError("Sign-in failed. Confirm the manager email and password.") from error
    finally:
        password = None
    output = root / "uploaded-files"
    output.mkdir(exist_ok=True)
    receipts = []
    for item in manifest["uploads"]:
        # Paths use server-generated IDs, never original filenames.
        file_id = item["id"]
        if not all(c.isalnum() or c in "-_" for c in file_id):
            raise RuntimeError("Invalid file ID")
        endpoint = ("/api/files/" if item["type"] == "media" else "/api/hr/applicants/")
        endpoint += urllib.parse.quote(file_id, safe="")
        if item["type"] == "cv":
            endpoint += "/cv"
        destination = output / (item["type"] + "-" + file_id + ".bin")
        temporary = destination.with_suffix(".part")
        digest = hashlib.sha256()
        size = 0
        try:
            request = urllib.request.Request(SITE + endpoint, headers={"Authorization": "Bearer " + token})
            with urllib.request.urlopen(request, timeout=120) as response, temporary.open("wb") as handle:
                while True:
                    chunk = response.read(1024 * 1024)
                    if not chunk:
                        break
                    handle.write(chunk)
                    digest.update(chunk)
                    size += len(chunk)
            if size != item["size"]:
                raise RuntimeError("File size changed. Request a fresh export.")
            temporary.replace(destination)
            receipts.append({**item, "local_file": str(destination.relative_to(root)), "sha256": digest.hexdigest()})
            print("Downloaded:", item["filename"])
        finally:
            temporary.unlink(missing_ok=True)
    (root / "uploads-download-receipt.json").write_text(json.dumps(receipts, ensure_ascii=False, indent=2), encoding="utf-8")
    print("All listed uploads downloaded and file sizes verified. Keep this directory with your database backup.")

if __name__ == "__main__":
    try:
        main()
    except Exception as error:
        print(str(error), file=sys.stderr)
        sys.exit(1)
