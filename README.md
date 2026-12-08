Subject: ARIES – Entra app registration fix needed (AADSTS500011)

Hi Guru,

ARIES is now deployed and reachable at https://aries.cloud.aep.com. Sign-in now reaches AEP's Entra tenant, but fails with this error:

AADSTS500011: The resource principal named api://833e92de-cf9b-49b5-a847-f639e2bcc6a3 was not found in the tenant 15f3c881-6b03-4ff6-8559-77bf5177818f.
Request Id: 60ededbe-a699-4a05-9b16-0c3726dc3802
Correlation Id: 01a25555-04eb-77f2-b5ab-16573f51a042
Timestamp: 2026-12-08T11:06:05Z

Could you please check the following on the app registration (Client ID 833e92de-cf9b-49b5-a847-f639e2bcc6a3)?

Expose an API: set the Application ID URI to exactly api://833e92de-cf9b-49b5-a847-f639e2bcc6a3, and add a scope named User.Read (who can consent: Admins and users; state: Enabled).
API permissions: add the app's own User.Read scope (My APIs → ARIES → User.Read), then click Grant admin consent.
Enterprise applications: confirm the app appears there. If "Assignment required" is set to Yes, please assign my account (celias@aep.com) or the ARIES user group.
Authentication: confirm the SPA redirect URIs include both https://aries.cloud.aep.com and https://aries.cloud.aep.com/.
Manifest: confirm requestedAccessTokenVersion (shown as accessTokenAcceptedVersion in the older manifest view) is set to 2.

Once that's done, I'll test sign-in again right away. Please let me know if you'd like a quick call to go through it together.

Thanks,
Christy
