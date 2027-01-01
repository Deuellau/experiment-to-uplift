"""Command line entry point. Stages get wired in as they are built."""

import argparse

import yaml


def load_config(path):
    with open(path) as f:
        return yaml.safe_load(f)


def main():
    parser = argparse.ArgumentParser()
    parser.add_argument(
        "--stage",
        choices=["ab", "sequential", "uplift", "all"],
        required=True,
    )
    parser.add_argument("--config", default="configs/config.yaml")
    args = parser.parse_args()

    load_config(args.config)
    raise SystemExit(f"Stage '{args.stage}' is not wired up yet.")


if __name__ == "__main__":
    main()
