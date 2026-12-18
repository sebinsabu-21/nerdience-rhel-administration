# Incident 1: Nginx Service Failure

## Summary
The Nginx web service became unavailable after the systemd service was stopped during a controlled failure simulation.

## Impact
The application on TCP port 18080 became unavailable.

## Detection
- systemctl is-active nginx returned inactive.
- curl returned connection refused.

## Investigation
Inspected service logs using journalctl -u nginx.
Systemd recorded the service stop operation.

## Root Cause
The Nginx systemd service was stopped intentionally for failure simulation.

## Recovery
Restarted Nginx using systemctl start nginx.

## Verification
- Service status: active
- HTTP response: 200 OK

## Preventive Actions
- Monitor Nginx service availability.
- Configure service monitoring and alerts.
- Review systemd logs during service failures.
