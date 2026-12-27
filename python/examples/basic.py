"""Example: credentials come from HITECHCLOUD_AI_SHIELD_KEY."""

from hitechcloud_ai_shield import AiShield, ApiError


def main() -> None:
    client = AiShield()
    try:
        print(client.models.list_models())
    except ApiError as exc:
        print(f"HTTP {exc.status} {exc.code or ''}: {exc.message}")


if __name__ == "__main__":
    main()
