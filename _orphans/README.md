# _orphans/

Scripts no longer wired into any entrypoint (`bash3lper`, `Bash3lper.sh`,
`Bash3lper-dial.sh`) or kept here pending a decision (rewrite, integrate,
or delete).

| Script | Why it's here |
|---|---|
| `scripts/bashelper_bashtop.sh` | Installer for `bashtop`; superseded by `tools.d/02-monitoring/20-btop.sh`. |
| `scripts/bashelper_cal.sh` | Standalone dialog calendar; not referenced anywhere. |
| `scripts/bashelper_color.sh` | `tput` color palette demo; not referenced anywhere. |
| `scripts/bashelper_Cronall.sh` | Dump-all-crons one-liner; duplicated by `tools.d/09-cron/10-show-all.sh`. |
| `scripts/bashelper_Info-system.sh` | Old MOTD-style system info; superseded by `tools.d/01-system/`. |
| `scripts/bashelper_Info2-system.sh` | Variant of the above; same status. |
| `scripts/bashelper_ipLogParser.sh` | Standalone IP-log parser utility; not wired in. |
| `scripts/bashelper_redhawk.sh` | Launches `redhawk.php` which is not present in the repo (broken). |
| `infos-author.sh` | Banner script that reads `echo-ban.txt` / `erreur32_.txt` (not in repo). |

These scripts are kept in git history and on disk for reference. Pick one of:

- **Reintegrate**: convert into a `tools.d/<category>/<NN-name>.sh` plugin with the
  metadata header (`title:`, `desc:`, `requires:`, `install:`, `tags:`, `doc:`).
- **Delete**: if redundant with an existing plugin, remove the file.
- **Fix**: if the script is broken (e.g. missing assets), restore the assets.
