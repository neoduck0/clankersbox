# Clankersbox

A consciously bloated Docker container that includes popular CLI AI agents/harnesses and tools they often need to operate well. The main purpose of it is to run agents in a container sandbox.

The Docker image is an Arch Linux environment. A `/workspace` directory is set up and should be used to mount the directory that the agents should have full access to.

> [!NOTE]
> This is a temporary solution until I figure out something with microVMs to allow agents to do Docker stuff safely, and as a side effect, with a stronger sandbox.

## Agents

- Pi
- Claude Code
- Codex
- GitHub Copilot
- Antigravity

## Install

Build the Docker image:

```sh
docker build -t clankersbox https://github.com/neoduck0/clankersbox.git
```

## Usage

Create and start a persistent container instance with `~/Projects` mounted:

```sh
docker run -dit --name clankersbox -v "$HOME/Projects:/workspace" clankersbox
```

Run an agent without a shell:

```sh
docker exec -it clankersbox pi
```

Run an interactive shell:

```sh
docker exec -it clankersbox bash
```

Stop the running container:

```sh
docker stop clankersbox
```

Start the stopped container:

```sh
docker start clankersbox
```
