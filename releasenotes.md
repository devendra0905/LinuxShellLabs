# LinuxShellLabs

## Release Notes

**Date** - **31 December 2026**

- Added Level 3 process monitoring and signal commands (`ps`, `top`, `pgrep`, `kill`, `pkill`, `free -m`) to `docs/LinuxShellLabs-commands.txt`.
- Added `scripts/process-check.sh` for quick CPU, memory, and disk triage snapshots.

---
**Date** - **30 December 2026**

Repository Standardization & Documentation Sync
- Renamed `docs/linux-commands.txt` to `docs/LinuxShellLabs-commands.txt` to follow repository-wide command file naming conventions.
- Removed the empty `labs/level1/.gitkeep` placeholder directory.
- Synced `README.md` with all 9 production scripts under `scripts/`, the centralized ShellCheck CI workflow, and the updated commands path.

---
**Date** - **28 December 2026**

- Added Level 5 production troubleshooting, security auditing, and log-parsing cheat sheet (`grep`, `awk`, `sed`, `lsof`, `lastb`) to `docs/linux-commands.txt`.
- Added `scripts/incident-triage.sh` for instant host incident snapshots covering load average, memory, disk usage, top CPU processes, deleted open files, and recent failed SSH attempts.

---
**Date** - **27 December 2026**

- Migrated `.github/workflows/shellcheck.yaml` to call the centralized reusable workflow from `CentralGitHubWorkflow`.
- Added GitHub Actions CI workflow (`.github/workflows/shellcheck.yaml`) to automatically lint `scripts/*.sh` using ShellCheck.
- Added `scripts/service-endpoint-check.sh` to check systemd service status, top memory-consuming processes, listening ports, recent journal logs, and HTTP endpoint health.

---
**Date** - **27 December 2026**

- Added executable read-only user & SSH security audit script (`scripts/user-audit.sh`).
- Verified Kubernetes control-plane & worker node status and Launch Template EBS sizing plan.
- Added SSL/TLS certificate expiry checker script (`scripts/ssl-cert-check.sh`) with configurable port and warning threshold.
- Added core Linux commands, Networking & Debugging, Log Search/Archives, and Git/GitHub CLI sections to `docs/linux-commands.txt` matching the existing clean format.
- Updated `docs/linux-commands.txt` with a complete A-Z reference covering EC2 disk expansion, cleanup, systemd, cron, Docker, Docker Compose, Kubernetes, and Git/GH CLI commands.

---
**Date** - **26 December 2026**

- Initialized repository folder structure (`docs/`, `labs/level1/`, `scripts/`).
- Added executable system health check script (`scripts/health-check.sh`) with overlay mount filtering.
- Added executable log analyzer script (`scripts/log-analyzer.sh`) for level counts, top IPs, and error summaries.
- Added executable backup script (`scripts/backup.sh`) with timestamped `.tar.gz` archiving and retention rotation.
- Added executable disk cleanup script (`scripts/disk-cleanup.sh`) with dry-run default, `--apply` journal/dnf cleanup, and optional `--docker` prune.
- Added executable service watchdog script (`scripts/service-watchdog.sh`) with check-only default, `--restart` auto-recovery, and timestamped logging.

---
**Date** - **26 December 2026**

- Initialized repository with standardized template files and documentation.
- Configured standard branches (`master`, `release`) and automated GitHub Pages deployment.
- Pre-configured centralized, reusable GitHub Actions workflows connected to `CentralGitHubWorkflow`.

---
For any query, please contact: [singh.devops2107@gmail.com](mailto:singh.devops2107@gmail.com)
