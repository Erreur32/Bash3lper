# Backup & sync

[← Back to index](INDEX.md)

## rsync helper

> Mirror a directory with sane presets (excludes, archive mode, dry-run)

- **Status:** ✅ available
- **Requires:** `rsync`
- **Tags:** backup,rsync,sync,mirror
- **Plugin:** `tools.d/12-backup/10-rsync-helper.sh`

**Documentation**

>   Interactive wrapper around rsync with three presets:
>     • home    - copies $HOME, skips ~/.cache, ~/snap, ~/.local/share/Trash
>     • etc     - copies /etc, preserving xattrs/ACLs (needs root for full read)
>     • custom  - you type the source path and we apply the standard preset
> 
>   Always asks for confirmation before the destructive run, with a
>   mandatory dry-run shown first (the same command + `-n`). Common flags:
>     -a    archive (recursion + symlinks + perms + times + group + owner)
>     -H    preserve hardlinks      -A xattrs   -X ACLs   -x stay on FS
>     --delete         delete files in DST that no longer exist in SRC
>     --info=progress2 single global progress bar

**Examples**

```bash
  rsync -aHAXxv --info=progress2 ~/ /mnt/backup/
  rsync -aHAXxv --delete /etc/ /mnt/backup/etc/
  rsync -aHAXxv -e 'ssh -p 22' /var/www/ user@host:/srv/www/
```

---

## restic status

> Snapshots, repo stats, integrity check (read-only)

- **Status:** ❌ not installed (`apt install restic`)
- **Requires:** `restic`
- **Tags:** backup,restic,snapshots,stats
- **Plugin:** `tools.d/12-backup/20-restic-status.sh`

**Documentation**

>   Read-only inspection of a restic repository. The repo is located via
>   $RESTIC_REPOSITORY (or asked interactively); the password is taken
>   from $RESTIC_PASSWORD / $RESTIC_PASSWORD_FILE / restic's own prompt.
> 
>   What it shows: snapshots list, cumulative size, raw vs. restore-size,
>   and a `restic check` integrity verification (no --read-data so it stays
>   fast - pass `full` at the prompt to opt into the long deep-read check).

**Examples**

```bash
  restic snapshots
  restic stats latest
  restic check
  restic check --read-data       # slow: re-reads every blob
```

---

## restic backup

> Create an encrypted snapshot (interactive)

- **Status:** ❌ not installed (`apt install restic`)
- **Requires:** `restic`
- **Tags:** backup,restic,snapshot,encrypted
- **Plugin:** `tools.d/12-backup/30-restic-backup.sh`

**Documentation**

>   Creates a new restic snapshot. Encrypts and deduplicates the data
>   automatically. The repo must already exist (`restic init` once).
> 
>   Workflow this entry runs:
>     1. read RESTIC_REPOSITORY (env or prompt)
>     2. read PATHS to back up (one per line, blank to finish)
>     3. read TAG (optional, helps identify snapshots later)
>     4. dry-run summary, then confirmation, then real backup
> 
>   First-time setup (do once, by hand):
>     restic init --repo /mnt/restic
>     export RESTIC_PASSWORD_FILE=~/.config/restic.pwd  # 600 perms

**Examples**

```bash
  restic init --repo /mnt/restic
  restic backup --tag pre-upgrade /etc /home
  restic forget --keep-daily 7 --keep-weekly 4 --prune
```

---

## rclone remotes

> Configured remotes with type and a usage hint

- **Status:** ❌ not installed (`apt install rclone`)
- **Requires:** `rclone`
- **Tags:** backup,rclone,cloud,sync
- **Plugin:** `tools.d/12-backup/40-rclone-listremotes.sh`

**Documentation**

>   Prints every remote configured in ~/.config/rclone/rclone.conf with
>   its backend type. Then, for each remote, runs a quick `rclone about`
>   to surface free/used quota when the backend supports it.
> 
>   First-time setup (interactive wizard):  rclone config
> 
>   Useful rclone commands:
>     rclone ls REMOTE:path
>     rclone copy LOCAL/  REMOTE:path/      # one-way copy
>     rclone sync LOCAL/  REMOTE:path/      # mirror (deletes too)
>     rclone mount REMOTE:path /mnt/x       # FUSE mount
>     rclone check LOCAL/ REMOTE:path/      # diff

**Examples**

```bash
  rclone listremotes --long
  rclone about REMOTE:
  rclone config
```

---

## tar.zst snapshot

> Quick compressed archive of a directory (zstd)

- **Status:** ✅ available
- **Requires:** `tar zstd`
- **Tags:** backup,tar,zstd,snapshot,quick
- **Plugin:** `tools.d/12-backup/50-tar-snapshot.sh`

**Documentation**

>   For "I'm about to do something risky and want a one-shot rollback"
>   moments. Compresses with zstd (fast, modern, tar-native via --zstd),
>   preserves perms/xattrs/ACLs (--xattrs --acls -p).
> 
>   Default destination: /var/backups/bash3lper/<basename>-YYYYmmdd-HHMMSS.tar.zst
>   The archive is private (umask 077): a snapshot of /etc holds /etc/shadow.
>   Override the directory by typing a different path at the prompt.

**Examples**

```bash
  tar --zstd --xattrs --acls -cpf snap.tar.zst /etc
  tar --zstd -tf snap.tar.zst | head            # peek
  tar --zstd -xpf snap.tar.zst -C /tmp/restore  # extract
```

---

