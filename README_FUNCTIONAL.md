# Paani Alert 2.0 — Advanced Functional Front-end Demo

## Run the app
1. Extract the ZIP file.
2. Open `stitch_aqua_alert_iot_dashboard/index.html` in Chrome, Edge, or Firefox.
3. For best GPS support, run with VS Code Live Server, or run `python -m http.server 8000` in this folder and open `http://localhost:8000`.
4. Internet is required for the Leaflet map tiles/library and Google Fonts. The app itself runs locally.

## Features implemented
- Citizen, Admin, and Water Department demo role selector.
- Quick water issue reporting: issue type, severity, description, compressed photo preview, address, and browser GPS coordinates.
- Rule-based priority suggestion based on description/severity. This is a local heuristic, not a Gemini/AI model.
- Issue list and GPS map with New / In progress / Fixed filters.
- Admin/department demo workspace to update issue and tanker statuses or delete reports.
- Community confirmation/support votes and share action.
- Tanker booking form, queue position, and delivery status tracking (status changes are made in the demo admin workspace).
- Water quality concern reports with optional pH/TDS fields and safety warning. These readings do not certify drinking-water safety.
- In-app alerts, browser notification permission request, and status-change alerts.
- English, Urdu, and Sindhi UI label translations.
- Accessibility settings: larger text, high contrast, and browser text-to-speech.
- Share app and WhatsApp share-link actions.
- Analytics and CSV export.
- Local browser persistence using localStorage.
- Original Stitch design screens and design-system file are preserved.

## Important limitations before real public launch
This ZIP is a front-end demonstration. Data is stored in localStorage on the current browser/device and is NOT shared with other users, municipal staff, or a central server. The role selector is a demo switch, not secure login or authorization. Browser notifications are permission setup plus in-app alerts; reliable push notifications need a server and push service. WhatsApp sharing opens a pre-filled share link; automated WhatsApp/SMS delivery needs approved provider APIs and backend credentials. AI photo understanding requires an AI API and secure backend; the priority helper currently uses simple local keyword rules. Tanker dispatch is a demo queue, not a real fleet/GPS tracking integration. Map pins require the user to submit GPS coordinates. No real water department connection is configured.

For a production rollout, add a backend/database, secure authentication and role-based permissions, file storage, audit logs, privacy/consent controls, rate limiting, notification provider, AI service, and agreements/integration with the local water authority.

## Cloud complaint receiving (new in this package)
This version includes a Supabase connector, Supabase Auth admin login, private photo storage, RLS SQL, and a Supabase Edge Function for Resend email + Twilio WhatsApp notifications. To activate it, follow `BACKEND_SETUP.md` and fill `backend-config.js`. Real notifications are not active until you create your own Supabase/Resend/Twilio accounts and deploy the Edge Function with secrets. Do not put provider secrets or Supabase service-role keys in browser files.
