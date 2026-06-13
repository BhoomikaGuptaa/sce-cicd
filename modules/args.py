import argparse


def get_args():
    parser = argparse.ArgumentParser(description="SCE CICD Server")
    parser.add_argument(
        "--development",
        action="store_true",
        help='Disables subprocess.run for git and docker. It will log what it would have ran and send a "Development Mode" notification to Discord.',
    )
    parser.add_argument(
        "--port", type=int, default=3000, help="Port to run the server on"
    )
    parser.add_argument(
        "--config",
        default="config.yml",
        help="path to config file, defaults to ./config.yml",
    )
    parser.add_argument(
        "--restart-on-push",
        default=None,
        help="Exit with code 10 when sce-cicd receives a push on this branch.",
    )
    parser.add_argument(
        "--restart-embed-status",
        choices=["success", "failure"],
        default=None,
        help="Send a restart notification embed with this status.",
    )
    parser.add_argument(
        "--restart-commit-hash",
        default=None,
        help="Commit hash to include in restart notification embed.",
    )
    parser.add_argument(
        "--restart-commit-title",
        default=None,
        help="Commit title to include in restart notification embed.",
    )
    parser.add_argument(
        "--notify-restart-only",
        action="store_true",
        help="Send the restart notification and exit without starting the server.",
    )

    return parser.parse_args()
