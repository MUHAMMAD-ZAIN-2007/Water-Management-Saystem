# Paani Alert 2.0 — Supabase + Email + WhatsApp setup

## What this ZIP contains
- Existing Paani Alert interface and local features.
- Supabase browser connector for `pa_cloud_reports`, `pa_cloud_tanker_requests`, and `pa_cloud_quality_reports`.
- Secure admin sign-in using Supabase Auth; admin records are read/updated only for users listed in `public.admin_users`.
- Supabase Edge Function `notify-admin` for Resend email and Twilio WhatsApp notifications.
- Visible footer status indicating local-demo, cloud-connected, or notification setup state.

## 1. Configure the browser connection
Open `backend-config.js` beside `index.html` and replace the two placeholder strings:
- `SUPABASE_URL`: Supabase Project URL (Project Settings → API).
- `SUPABASE_ANON_KEY`: the Publishable key (or legacy anon key).

Do not put a `service_role`/secret key, Resend API key, Twilio token, or database password in this file.

## 2. Database
If Table Editor already shows `pa_cloud_reports`, `pa_cloud_tanker_requests`, and `pa_cloud_quality_reports`, the cloud schema is already installed: **do not run it again**.
Otherwise, run `supabase/schema.sql` once in Supabase SQL Editor. It uses `pa_cloud_*` names and leaves your earlier tables intact.

## 3. Create the admin login
1. Supabase → Authentication → Users → Add user. Create the admin email and password.
2. Copy that user's UUID.
3. Run this in SQL Editor, replacing the UUID:
   ```sql
   insert into public.admin_users (user_id)
   values ('PASTE_AUTH_USER_UUID_HERE')
   on conflict (user_id) do nothing;
   ```
4. In Paani Alert, choose Admin and sign in in the Admin tab using that email/password.
5. The role dropdown alone does not grant admin access. Never make a public user an admin.

Citizen submissions are allowed without an account by the current public-submit policies. Admin dashboard data requires the secure admin login.

## 4. Configure Email (Resend)
1. Create an account at https://resend.com/.
2. Verify a sending domain (or use the sender allowed by your Resend account for testing).
3. Create an API key. Keep it secret; do not put it in `backend-config.js`.
4. Set Supabase Edge Function secrets:
   - `ADMIN_EMAIL` = the email address that should receive alerts.
   - `EMAIL_FROM` = `Paani Alert <alerts@your-verified-domain.com>` (must match your verified sender/domain).
   - `RESEND_API_KEY` = your Resend API key.

## 5. Configure WhatsApp (Twilio)
1. Create a Twilio account at https://www.twilio.com/.
2. Enable the WhatsApp Sandbox for testing, or configure an approved WhatsApp sender.
3. Join the sandbox from the admin's WhatsApp phone if using sandbox mode.
4. Set these Edge Function secrets:
   - `TWILIO_ACCOUNT_SID`
   - `TWILIO_AUTH_TOKEN`
   - `TWILIO_WHATSAPP_FROM` = Twilio's exact WhatsApp sender, e.g. `whatsapp:+14155238886` (use the sender shown in your Twilio console).
   - `ADMIN_WHATSAPP` = destination in international format, e.g. `whatsapp:+92XXXXXXXXXX`.

## 6. Deploy notifications
Install the Supabase CLI, open a terminal in this project folder, then run:
```bash
supabase login
supabase link --project-ref YOUR_PROJECT_REF
supabase secrets set ADMIN_EMAIL="admin@example.com" EMAIL_FROM="Paani Alert <alerts@your-verified-domain.com>" RESEND_API_KEY="YOUR_RESEND_API_KEY" TWILIO_ACCOUNT_SID="YOUR_TWILIO_ACCOUNT_SID" TWILIO_AUTH_TOKEN="YOUR_TWILIO_AUTH_TOKEN" TWILIO_WHATSAPP_FROM="whatsapp:+14155238886" ADMIN_WHATSAPP="whatsapp:+92XXXXXXXXXX"
supabase functions deploy notify-admin
```
If you are enabling only one channel, set only that channel's secrets. The function is configured for public invocation because citizens can submit without signing in. This makes rate-limiting/CAPTCHA important before public launch; do not advertise the endpoint widely until abuse protection is added.

## 7. Run and test
Run from the extracted project folder:
```bash
python -m http.server 8000
```
Open `http://localhost:8000`. VS Code Live Server is also fine.
1. Submit one test complaint.
2. In Supabase Table Editor, refresh `pa_cloud_reports`; a row should appear.
3. Sign in as the admin in the Admin tab; cloud records should load.
4. Check the footer: it should say cloud connected. If notification secrets/function are missing, it will say notifications are pending/not deployed.

## Important
- The ZIP intentionally contains placeholders for your project URL and public key; your actual values are not included in the upload, so you must paste them into `backend-config.js`.
- Existing local browser demo records are kept in localStorage. On the next save they are synced to the cloud; records already present are not inserted twice.
- Photos upload to a private `complaint-photos` bucket. Public insert policy allows uploads; only admins can read photos.
- Email/WhatsApp messages go to the admin destination only. Citizen status updates are not automatically messaged.
- Twilio WhatsApp Sandbox recipients must join the sandbox. Production WhatsApp messaging may require Meta/Twilio approval and approved templates.
- This prototype still needs CAPTCHA/rate limits, privacy notice, retention rules, backups, and operational ownership before public launch.
