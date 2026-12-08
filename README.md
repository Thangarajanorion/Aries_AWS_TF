Now replace them:

cmd
notepad modules\ecs\main.tf

Press Ctrl+H, then:

Find what: 00d83faf-f4c5-4ae7-a8d9-ab95021bb824 → Replace with: 833e92de-cf9b-49b5-a847-f639e2bcc6a3 → Replace All (3 replacements)
Find what: 17c29566-c09c-42c8-bfc8-6a041ba809b2 → Replace with: 15f3c881-6b03-4ff6-8559-77bf5177818f → Replace All (2 replacements)
Save (Ctrl+S) and close

Check: the same findstr command must now print nothing:

cmd
findstr /s /n "00d83faf-f4c5-4ae7-a8d9-ab95021bb824 17c29566-c09c-42c8-bfc8-6a041ba809b2" *.tf *.tfvars

And confirm the new values are in place:

cmd
findstr /n "833e92de 15f3c881" modules\ecs\main.tf

It should show the same lines 99, 100, 101, 182 and 186 with the AEP values.

Then continue with step 4 (plan and apply), and in parallel ask Guru to add the redirect URI without the slash (step 3).
