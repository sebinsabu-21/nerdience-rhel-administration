# Linux System Administration PoC
## Nerdience Technologies - Linux Intern Machine Test

### 1. Project Overview
This project demonstrates Linux system administration using Rocky Linux 9.7, Ansible, LVM, SELinux, firewalld, systemd, Podman, Prometheus and Grafana.

### 2. Environment
- OS: Rocky Linux 9.7
- Hostname: Astra
- CPU: 4 vCPU
- RAM: 4 GB
- Container runtime: Podman
- Configuration management: Ansible
- Monitoring: Prometheus, Node Exporter and Grafana

### 3. Storage and LVM
Volume group: vg_nerdience

| Logical Volume | Mount Point | Filesystem |
|---|---|---|
| lv_data | /data | XFS |
| lv_app | /srv/app | XFS |
| lv_logs | /var/log/app | XFS |
| lv_monitoring | /opt/monitoring | XFS |

The monitoring logical volume was allocated 15 GB.

### 4. Security
- SELinux configured in Enforcing mode.
- TCP port 18080 assigned http_port_t.
- Firewalld allows application access on port 18080.
- Ansible security playbook: ansible/security.yml.

### 5. Application and systemd
- Nginx application runs on TCP port 18080.
- Containerized application runs using Podman on port 18081.
- Application container is managed using a Quadlet systemd unit.
- Application health test: tests/check-app.sh.

### 6. CI/CD
GitHub Actions builds the application container image and pushes it to GitHub Container Registry (GHCR).

Repository:
https://github.com/sebinsabu-21/nerdience-rhel-administration

Note: Application deployment to the VM was performed manually using the published GHCR image and Quadlet. Automatic remote deployment is not implemented.

### 7. Monitoring
- Prometheus: http://localhost:9090
- Grafana: http://localhost:3000
- Node Exporter: port 9100
- Grafana dashboards include CPU, memory and root filesystem usage.
- Prometheus alert rule: InstanceDown.

### 8. Incident Simulations
Two controlled incidents were tested:
1. Nginx systemd service stopped, investigated through journalctl and restarted.
2. Application firewall port temporarily removed, connectivity tested and port restored.

Reports are available in docs/incidents/.

### 9. Repository Structure
- ansible/: Ansible playbooks and requirements
- app/: Container application and Dockerfile
- systemd/: Quadlet unit
- monitoring/: Prometheus configuration and alert rules
- tests/: Application health check
- docs/incidents/: Incident reports
- docs/screenshots/: Evidence screenshots

### 10. Setup and Verification
Run the following checks:

    sudo lvs
    findmnt
    getenforce
    sudo firewall-cmd --list-ports
    systemctl status nginx
    sudo podman ps
    curl http://localhost:18080
    curl http://localhost:18081

### 11. Assumptions and Limitations
- Rocky Linux 9.7 was used as a RHEL-compatible platform.
- Monitoring is deployed through Podman containers.
- GHCR build and push are automated; remote deployment is manual.
- Grafana dashboards are configured through the Grafana interface.
- Incident simulations were performed in a controlled test environment.

### 12. Security Notes
Do not commit passwords, access tokens or private keys.
Change default Grafana credentials before production use.
Restrict monitoring ports to trusted networks in production.
