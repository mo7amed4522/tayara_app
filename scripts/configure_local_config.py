#!/usr/bin/env python3
"""Generate the ignored Xcode settings required by the local .env file."""

from pathlib import Path


ROOT = Path(__file__).resolve().parents[1]
ENV_FILE = ROOT / ".env"
LOCAL_XCCONFIG = ROOT / "ios" / "Flutter" / "Local.xcconfig"
ANDROID_STRINGS = (
    ROOT / "android" / "app" / "src" / "main" / "res" / "values" / "strings.xml"
)


def read_env() -> dict[str, str]:
    if not ENV_FILE.is_file():
        raise SystemExit("Missing .env. Copy .env.example to .env and fill it in.")

    values: dict[str, str] = {}
    for line in ENV_FILE.read_text(encoding="utf-8").splitlines():
        line = line.strip()
        if not line or line.startswith("#") or "=" not in line:
            continue
        key, value = line.split("=", 1)
        values[key.strip()] = value.strip().strip("\"'")
    return values


def main() -> None:
    env = read_env()
    reversed_client_id = env.get("GOOGLE_REVERSED_CLIENT_ID", "")
    facebook_app_id = env.get("FACEBOOK_APP_ID", "")
    if not reversed_client_id:
        raise SystemExit("Missing GOOGLE_REVERSED_CLIENT_ID in .env.")

    LOCAL_XCCONFIG.write_text(
        "GOOGLE_REVERSED_CLIENT_ID = "
        f"{reversed_client_id}\n"
        "FACEBOOK_APP_ID = "
        f"{facebook_app_id}\n",
        encoding="utf-8",
    )

    if facebook_app_id:
        if not facebook_app_id.isdigit():
            raise SystemExit("FACEBOOK_APP_ID must contain digits only.")
        ANDROID_STRINGS.write_text(
            "<?xml version=\"1.0\" encoding=\"utf-8\"?>\n"
            "<resources>\n"
            f'    <string name="facebook_app_id">{facebook_app_id}</string>\n'
            f'    <string name="fb_login_protocol_scheme">fb{facebook_app_id}</string>\n'
            "</resources>\n",
            encoding="utf-8",
        )
    else:
        ANDROID_STRINGS.write_text(
            "<?xml version=\"1.0\" encoding=\"utf-8\"?>\n"
            "<resources>\n"
            '    <string name="facebook_app_id"></string>\n'
            '    <string name="fb_login_protocol_scheme">fb</string>\n'
            "</resources>\n",
            encoding="utf-8",
        )

    print("Generated local iOS and Android configuration from .env.")


if __name__ == "__main__":
    main()
