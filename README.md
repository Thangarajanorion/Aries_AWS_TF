ARIES POC – Outbound access justification

1. login.microsoftonline.com (Required)
   - Why: Checks that each user's sign-in token is genuine, using Microsoft's public signing keys. Without it, no user can be verified and every request fails.
   - Sent: A simple request for the public keys; no user data.
   - Received: Microsoft's public signing keys.

2. graph.microsoft.com (Only if confirmed by the dev team)
   - Why: Reads the signed-in user's profile and groups to assign their ARIES role.
   - Sent: The user's sign-in token.
   - Received: Name, email and group IDs.

3. login.windows.net (Only if confirmed by the dev team)
   - Why: Older Entra ID endpoint, used by some libraries for older-format tokens.
   - Sent / Received: Same as item 1.

Security notes
   - Outbound HTTPS (TCP 443) only, to Microsoft's official Entra ID endpoints; no inbound access.
   - The same endpoints AEP desktops already use for Microsoft 365 sign-in.
   - Please exclude these domains from SSL inspection.
   - To be removed after the POC (~30 days).
