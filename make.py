import os
import argparse
import subprocess

parser = argparse.ArgumentParser()
parser.add_argument(
    "-b", "--build", help="Build the Docker container", action="store_true"
)
parser.add_argument(
    "-p", "--project", help="Start the given project. Must have built before."
)

args = parser.parse_args()

if args.build:
    print("Building.")
    subprocess.run(["docker", "build", "-t", "vibe", "."])

if args.project:
    print(f"Running project: {args.project}")

    path_to_rootfs = f"./{args.project}/rootfs"
    path_to_config = f"./{args.project}/.config"
    # TODO make it work without the seccomp override
    os.execvp(
        "docker",
        [
            "docker",
            "run",
            "--security-opt",
            "seccomp=unconfined",
            "-v",
            path_to_rootfs + ":/home/vibe/persistent",
            "-v",
            path_to_config + ":/home/vibe/.config",
            "-v",
            "./.codex:/home/vibe/.codex",
            "-it",
            "vibe",
        ],
    )

if not args.build and not args.project:
    parser.print_help()
