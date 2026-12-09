Destination	Why ARIES needs it	What is sent / received	Required?
login.microsoftonline.com	Checks that each user's sign-in token is genuine, using Microsoft's public signing keys. Without it, no user can be verified and every request fails.	Sent: a simple request for the public keys; no user data. Received: Microsoft's public signing keys.	Yes, mandatory
graph.microsoft.com	Reads the signed-in user's profile and groups to assign their ARIES role.	Sent: the user's sign-in token. Received: name, email, group IDs.	Only if the dev team confirms
login.windows.net	Older Entra ID endpoint, used by some libraries for older-format tokens.	Same as the first row	Only if the dev team confirms
