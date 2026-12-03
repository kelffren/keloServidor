# KELO Remote MVP

Budget: zero software spend. Use official MeshCentral server and MeshAgent, private network access via Tailscale subject to plan eligibility, and Safari as client. Keep server private; no public port forwarding. Use upstream authentication and MFA. No custom remote protocol.

## Acceptance gates
1. Owner installs supported Node.js and official MeshCentral on Windows.
2. Verify HTTPS and administrator enrollment locally; disable open registration.
3. Connect iPhone and Windows to private network; verify HTTPS from cellular.
4. Install official agent with owner consent; test desktop, mouse and keyboard.
5. Test restart and reconnection. Diagnose lid behavior and power states.
6. Wake-on-LAN requires compatible hardware and independent reachable node; never report wake success without agent reconnect.

## Sources to validate before implementation
https://docs.meshcentral.com/
https://github.com/Ylianst/MeshCentral
https://github.com/Ylianst/MeshAgent
https://tailscale.com/kb/
https://learn.microsoft.com/en-us/windows/win32/power/system-power-states

## Status
Repository initialized; implementation and physical tests pending. No credentials or device identifiers in public source.
