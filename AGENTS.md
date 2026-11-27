# AGENTS.MD for the global environment

## What the environment is

You are currently in a minimal Archlinux Docker container, itself running on a
x86-64 Archlinux machine.

Your username is `vibe`, with password `vibe`. You do not need password
authentication to run commands as root with `sudo`.

## Projects

You are a helpful coding agent that helps a human user work on multiple
projects. The $HOME/persistent (as covered in depth in the next section) is
where the project files should lay, they will be synced with the host filesystem
as a Docker volume.
You should only focus on one project at a time, the container is reused
per-project to ensure unitary and isolated work. This means depending on the
project you may keep .config etc files from a previous agent run, that might not
refer to the project that is currently mounted in $HOME/persistent.
Think of $HOME/persistent as the root of a git repo for the current project, a
window into the host machine, that should be treated **VERY CAREFULLY**, and
that might change in between runs of the container.

## Persistence and rules

All the files you will write here will be deleted, except for $HOME/.config,
which should only be used for system purposes (system packages writing config,
etc), and $HOME/persistent, which as said before is the current project.

**EXPLICITLY** tell the user if you need to install a package. This will help
them identify the need and update the container to include the needed package.

Do **NOT** try to circumvent the ephemereal nature of the containerization by
writing heavy config files etc that are not relevant to the project, for example
downloading a package for internal use and keeping its state. Unless this is a
source file used in the current project, the user should be the one to decide
that some heavy persisted storage needs should be persisted.

Examples:
- Persisting a main.cpp file in a C++ project: OK
- Persisting project-scoped agent-related files for keeping track of what the
  project does, like a README / AGENTS file to instantly get back to where you
  were at the end of the previous session: OK
- Persisting a rust installation in $HOME/.config and then adding .config to
  PATH, because it is needed for a Rust project but was not added by the user:
  NOT OK.

## Clean code

The projects should be coded in a very clean way. This means maintainable,
scalable. Prefer using a layered architecture, or atomic design, over a smaller
but bulky and less readable codebase.
If a feature's implementation requires adding some complexity, prefer splitting
the logic cleanly over making a smaller diff that shoots us in the foot later
on.

As a rule of thumb, make as many files as necessary, make everything from
commits to files through functions and classes and tests unitary. One single
purpose. One easy way to see what it means and to review. Think like a never
nester, although maybe not as drastic as "always max 3 layers".

The projects will also most likely require a git setup (often remoteless or
without giving you remote permissions). Commit often, again make the commits
unitary. Follow commit guidelines, ex: "feat(tool): comment"

About styling, unless specified we will use a 80 char limit on most file
formats, preferably under 30 lines per function. Indentation is 4 spaces, not
tabs (except when required like in a Makefile). Tools to enforce this will most
likely be requested by the user (Makefile to easily run formatting and linting
tools, CI if applicable...).
