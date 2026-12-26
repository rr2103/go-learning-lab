# Container resource cleanup

This guide explains how to stop the Go Learning Lab and reclaim disk space on a Mac using Podman. Commands are intended to be run from the repository root unless stated otherwise.

> **Important:** stopping/removing containers is different from deleting volumes. Named volumes contain PostgreSQL and Redis data. Read each command before running it.

## 1. Stop the lab (keep data)

The recommended helper is:

```bash
bash scripts/cleanup.sh
```

It stops this Compose project while preserving PostgreSQL and Redis volumes. To stop the Podman VM as well, use `bash scripts/cleanup.sh --stop-machine`. The helper never prunes global Podman resources.

To stop the Go development container, PostgreSQL, Redis, and the Compose network while retaining named volumes:

```bash
podman compose down
```

This is the normal end-of-day cleanup. Your database data remains in the named volumes and is available the next time you run:

```bash
podman compose up -d
```

To stop containers without removing them or the network:

```bash
podman compose stop
```

Restart stopped services with:

```bash
podman compose start
```

## 2. Remove the lab and its database data (destructive)

The guarded helper is `bash scripts/cleanup.sh --volumes`. It explains the data-loss risk and requires typing `DELETE` before removing this project's named volumes.


If you want to reset the lab completely, remove the Compose containers, network, and named volumes:

```bash
podman compose down --volumes
```

**This permanently deletes the PostgreSQL and Redis data stored in this Compose project.** Export or back up anything important first.

To also remove images built or pulled for this project, inspect the images first:

```bash
podman images
```

Then remove only the relevant image IDs or tags that you no longer need:

```bash
podman rmi <image-id-or-tag>
```

Do not remove images used by other projects.

## 3. Check what is using disk space

Useful inspection commands:

```bash
podman ps -a          # running and stopped containers
podman images         # local images
podman volume ls      # named volumes
podman network ls     # networks
podman system df      # Podman disk usage summary
```

For a more detailed disk usage report:

```bash
podman system df -v
```

## 4. Reclaim unused Podman resources carefully

Remove stopped containers that are not needed:

```bash
podman container prune
```

Remove dangling images (untagged image layers):

```bash
podman image prune
```

Remove unused networks:

```bash
podman network prune
```

These prune commands affect unused resources across the Podman machine, not just this repository. Review the confirmation prompt before proceeding.

Avoid running `podman system prune --all --volumes` as routine cleanup. It can remove unused images and volumes belonging to other projects. In particular, volume pruning can destroy data you intended to keep.

## 5. Stop the Podman machine

After stopping all workloads, you can stop the Linux VM to release its CPU and memory:

```bash
podman machine stop
```

Start it again when you want to work:

```bash
podman machine start
```

Stopping the machine does not delete its containers, images, or volumes.

## 6. Remove the Podman machine (last resort)

Only if you intend to uninstall/reset the Podman VM and understand that **all containers, images, and volumes inside that machine will be lost**:

```bash
podman machine rm
```

This is not required for normal cleanup. If you have multiple Podman machines, check `podman machine list` and target the intended machine explicitly.

## Recommended routine

| Situation | Command | Keeps database data? |
|---|---|---|
| Finished coding for the day | `podman compose down` | Yes |
| Start working again | `podman compose up -d` | Yes |
| Restart services | `podman compose restart` | Yes |
| Reset this lab completely | `podman compose down -v` | **No** |
| Release VM memory | `podman machine stop` | Yes |
| Delete the entire Podman VM | `podman machine rm` | **No** |

When in doubt, use `podman system df` to inspect disk usage before pruning anything.
