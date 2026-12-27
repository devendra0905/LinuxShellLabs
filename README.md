# LinuxShellLabs

## 27 December 2026
- Added Networking & Debugging, Log Search/Archives, and Git/GitHub CLI sections to `docs/linux-commands.txt` matching the existing clean format.

## 26 December 2026 (Update)
- Updated `docs/linux-commands.txt` with a complete A-Z reference covering EC2 disk expansion, cleanup, systemd, cron, Docker, Docker Compose, Kubernetes, and Git/GH CLI commands.
- Verified Kubernetes control-plane & worker node status and Launch Template EBS sizing plan.

## Release Notes

**Date** - **26 December 2026**

- Initialized repository folder structure (`docs/`, `labs/level1/`, `scripts/`).
- Added core Linux commands reference in `docs/linux-commands.txt`.
- Added executable system health check script (`scripts/health-check.sh`) with overlay mount filtering.
- Added executable log analyzer script (`scripts/log-analyzer.sh`) for level counts, top IPs, and error summaries.
- Added executable service watchdog script (`scripts/service-watchdog.sh`) with check-only default, `--restart` auto-recovery, and timestamped logging.
- Added executable disk cleanup script (`scripts/disk-cleanup.sh`) with dry-run default, `--apply` journal/dnf cleanup, and optional `--docker` prune.
- Added executable backup script (`scripts/backup.sh`) with timestamped `.tar.gz` archiving and retention rotation, and updated `docs/linux-commands.txt` with disk, service, and cron commands.

---

**Date** - **26 December 2026**

- Initialized repository with standardized template files and documentation.
- Configured standard branches (`master`, `release`) and automated GitHub Pages deployment.
- Pre-configured centralized, reusable GitHub Actions workflows connected to `CentralGitHubWorkflow`.

---

For any query, please contact: [singh.devops2107@gmail.com](mailto:singh.devops2107@gmail.com)
