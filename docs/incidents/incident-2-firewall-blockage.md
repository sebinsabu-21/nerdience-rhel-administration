# Incident 2: Firewall Port Blockage

## Summary
The application became unreachable after TCP port 18080 was temporarily removed from the active firewalld configuration.

## Impact
External access to the Nginx application was interrupted.

## Detection
A curl request to the application failed during the firewall test.

## Investigation
Checked the active firewall configuration using:
firewall-cmd --list-ports

## Root Cause
The application port 18080/tcp was temporarily removed from the active firewall configuration during a controlled failure simulation.

## Recovery
Restored the port using:
firewall-cmd --add-port=18080/tcp

Also verified the permanent firewall configuration.

## Verification
- Firewall port: 18080/tcp
- Nginx HTTP response: 200 OK

## Preventive Actions
- Maintain documented firewall rules.
- Verify required ports after firewall changes.
- Monitor application availability.
