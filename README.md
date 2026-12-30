# LinuxShellLabs

Linux system administration, shell scripting automation, and production troubleshooting repository under `devendra0905`. Includes automated linting via ShellCheck in GitHub Actions.

## Repository Structure

* `.github/` — Centralized configuration, Dependabot, and reusable GitHub Actions workflows (including `shellcheck.yaml` connected to `CentralGitHubWorkflow`).
* `scripts/` — Production-style Bash automation and troubleshooting scripts
  * `backup.sh` — Automated directory backup utility
  * `disk-cleanup.sh` — Disk usage monitoring and cleanup script
  * `health-check.sh` — System health check (CPU, memory, disk, uptime)
  * `incident-triage.sh` — Instant host incident snapshot (load, memory, disk, top CPU, deleted open files, failed SSH logins)
  * `log-analyzer.sh` — Log parsing and error summary tool
  * `process-check.sh` — Quick process, CPU, memory (MB), and root disk triage script
  * `service-endpoint-check.sh` — Systemd service status, listening ports, journal logs, and HTTP endpoint health check
  * `service-watchdog.sh` — Service availability watchdog with restart logic
  * `ssl-cert-check.sh` — TLS/SSL certificate expiry verification script
  * `user-audit.sh` — Linux user and privilege auditing script
* `docs/` — Supporting documentation and command references
  * `LinuxShellLabs-commands.txt` — Level 1 to Level 5 Linux administration, security auditing, and log-parsing cheat sheet
* `README.md` — Project overview and documentation
* `releasenotes.md` — Release notes and update history

## Branch Strategy

* `master` — protected production/main branch
* `release` — working branch for changes and Pull Requests
* `gh-pages` — auto-generated release notes site

## Quick Start

    chmod +x scripts/*.sh
    ./scripts/health-check.sh
    ./scripts/incident-triage.sh

For any query, please contact: [singh.devops2107@gmail.com](mailto:singh.devops2107@gmail.com)
