import { serve } from "https://deno.land/std@0.224.0/http/server.ts";

const cors = {
  "Access-Control-Allow-Origin": "*",
  "Access-Control-Allow-Headers": "authorization, x-client-info, apikey, content-type",
  "Access-Control-Allow-Methods": "POST, OPTIONS",
};
const json = (body: unknown, status = 200) => new Response(JSON.stringify(body), {
  status, headers: { ...cors, "Content-Type": "application/json" },
});
const safe = (v: unknown, max = 500) => String(v ?? "").replace(/[<>]/g, "").slice(0, max);

serve(async (req) => {
  if (req.method === "OPTIONS") return new Response("ok", { headers: cors });
  if (req.method !== "POST") return json({ error: "Method not allowed" }, 405);
  try {
    const body = await req.json();
    const kind = safe(body.record_type, 30);
    const r = body.record ?? {};
    if (!["reports", "tankers", "quality"].includes(kind)) return json({ error: "Invalid record type" }, 400);

    const adminEmail = Deno.env.get("ADMIN_EMAIL") ?? "";
    const from = Deno.env.get("EMAIL_FROM") ?? "Paani Alert <alerts@your-verified-domain.com>";
    const subject = kind === "reports" ? "New Paani Alert complaint" : kind === "tankers" ? "New Paani Alert tanker request" : "New water quality report";
    const details = kind === "reports"
      ? `ID: ${safe(r.id)}\nIssue: ${safe(r.type)}\nPriority: ${safe(r.priority)}\nAddress: ${safe(r.address)}\nDescription: ${safe(r.description, 1200)}`
      : kind === "tankers"
      ? `ID: ${safe(r.id)}\nName: ${safe(r.name)}\nPhone: ${safe(r.phone)}\nAddress: ${safe(r.address)}\nSize: ${safe(r.size)}\nPriority: ${safe(r.priority)}`
      : `Concern: ${safe(r.concern)}\nSource: ${safe(r.source)}\nAddress: ${safe(r.address)}\npH: ${safe(r.ph)}\nTDS: ${safe(r.tds)}\nNotes: ${safe(r.notes, 1200)}`;

    const outcomes: Record<string, string> = { email: "not_configured", whatsapp: "not_configured" };
    const resendKey = Deno.env.get("RESEND_API_KEY");
    if (adminEmail && resendKey) {
      const mail = await fetch("https://api.resend.com/emails", {
        method: "POST",
        headers: { Authorization: `Bearer ${resendKey}`, "Content-Type": "application/json" },
        body: JSON.stringify({ from, to: [adminEmail], subject, text: details }),
      });
      outcomes.email = mail.ok ? "sent" : `failed_${mail.status}`;
    }

    const sid = Deno.env.get("TWILIO_ACCOUNT_SID");
    const token = Deno.env.get("TWILIO_AUTH_TOKEN");
    const waFrom = Deno.env.get("TWILIO_WHATSAPP_FROM");
    const waTo = Deno.env.get("ADMIN_WHATSAPP");
    if (sid && token && waFrom && waTo) {
      const params = new URLSearchParams({ From: waFrom, To: waTo, Body: `${subject}\n${details}`.slice(0, 1500) });
      const auth = btoa(`${sid}:${token}`);
      const sent = await fetch(`https://api.twilio.com/2010-04-01/Accounts/${sid}/Messages.json`, {
        method: "POST", headers: { Authorization: `Basic ${auth}`, "Content-Type": "application/x-www-form-urlencoded" }, body: params,
      });
      outcomes.whatsapp = sent.ok ? "sent" : `failed_${sent.status}`;
    }
    return json({ ok: true, outcomes });
  } catch (error) {
    console.error(error);
    return json({ error: "Notification processing failed" }, 500);
  }
});
