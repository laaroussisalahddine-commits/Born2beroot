# 05 — Remaining configuration checklist

Status: pending. Requirements follow the Born2beRoot v5.2 subject. Add tested commands to this guide as each step is performed.

## Password policy

- [ ] Configure password maximum age: 30 days.
- [ ] Configure password minimum age: 2 days.
- [ ] Configure expiration warning: 7 days.
- [ ] Configure PAM password quality: minimum 10 characters, uppercase, lowercase, digit, at most 3 consecutive identical characters, no username in password.
- [ ] Require at least 7 changed characters compared with the previous password (not required for root).
- [ ] Enforce applicable quality rules for root.
- [ ] Apply aging rules to existing relevant accounts and change their passwords, including root, after configuration.
- [ ] Verify password aging and quality rules.

## SSH

- [ ] Install OpenSSH server.
- [ ] Configure TCP port `4242`.
- [ ] Disable root SSH login.
- [ ] Validate server configuration and enable service at startup.
- [ ] Configure VirtualBox NAT port forwarding for host access; bind to loopback for local testing.
- [ ] Test a normal-user connection from the host and verify root login is denied.

## UFW

- [ ] Install UFW.
- [ ] Allow TCP port `4242` before enabling the firewall.
- [ ] Ensure no other inbound ports are allowed for the mandatory configuration.
- [ ] Verify active status and startup behavior.
- [ ] Add only necessary bonus-service ports when implementing the bonus.

## AppArmor

- [ ] Verify AppArmor is installed and active at startup.
- [ ] Inspect loaded profiles and enforcement status.

## Monitoring

- [ ] Write `monitoring.sh` in Bash.
- [ ] Display architecture and kernel version.
- [ ] Display physical CPUs and virtual CPUs.
- [ ] Display RAM availability and utilization percentage.
- [ ] Display storage availability and utilization percentage.
- [ ] Display current CPU utilization percentage.
- [ ] Display last boot date and time.
- [ ] Display LVM status.
- [ ] Display active connections.
- [ ] Display connected users.
- [ ] Display IPv4 and MAC address.
- [ ] Display number of commands executed with sudo.
- [ ] Broadcast with `wall` at startup and every 10 minutes using cron.
- [ ] Verify no errors appear and demonstrate stopping the scheduled broadcast without modifying the script.

## Bonus

- [x] Seven-volume encrypted LVM partition layout.
- [ ] Install and configure Lighttpd.
- [ ] Install and configure MariaDB.
- [ ] Install and configure PHP and required modules.
- [ ] Deploy and verify a functional WordPress website.
- [ ] Add one useful service (not NGINX or Apache2).
- [ ] Adjust UFW and VirtualBox networking for required bonus access.
- [ ] Test all mandatory requirements again before bonus evaluation.

The bonus is evaluated only when the mandatory part is fully correct.

Next: [Submission](06-submission.md).
