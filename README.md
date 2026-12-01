# BranchAudit — Bank Concurrent Audit Tracker V4

A fresh V4 build for tracking bank branch concurrent audit work. V3 files, tables and deployment are not modified.

## Features
- Email + password sign-up/sign-in (no magic-link login flow).
- Dashboard with total/completed/open counts, completion rate, process chart, status chart and unit-wise progress.
- Disbursement and collection checkpoints for Unit 1–7 and IRU.
- Update checkpoint status, due date and working remarks.
- Sample/evidence register and follow-up register.
- CSV export of checkpoint tracker.
- Supabase Row Level Security: each signed-in user sees only their own rows.

## Important checklist note
The app starts with 27 disbursement and 19 collection **numbered placeholder checkpoints per unit**, matching the structure of the V3 starter. These are not an authoritative audit programme. Replace the placeholder names with your approved branch audit checklist before relying on them for audit work.

## Setup (recommended: completely new Supabase project)
1. Create a NEW project at Supabase. Keep your V3 project untouched.
2. Open the new project's **SQL Editor** → **New query**.
3. Open `supabase_schema.sql`, copy the complete contents, paste into SQL Editor and click **Run**.
4. In Supabase → **Authentication** → **Providers** → Email, enable Email provider. For a simple personal test, you may turn **Confirm email** off. If you keep confirmation on, confirm the signup email before signing in.
5. In Supabase → **Project Settings** → **API** (or **API Keys**), copy the Project URL and the **publishable** key (or legacy anon/public key). Never use `service_role` / secret key.
6. Open `index.html` locally or deploy this folder to a NEW GitHub repository and a NEW Netlify site.
7. In the app, paste the new V4 Project URL and publishable/anon key, click Connect, then create your account.
8. On first sign-in, the app seeds your private checkpoint rows automatically.

## Netlify deployment
Create a new GitHub repository (e.g. `bank-concurrent-audit-v4`), upload the five files in this folder to the repository root, then import that repository in Netlify. Build command: leave blank. Publish directory: `.`. Do not overwrite the V3 repo/site.

## Data tables
`audit_v4_checkpoints`, `audit_v4_samples`, `audit_v4_followups`, `audit_v4_activity_log`. All are separate V4 tables with owner-based RLS policies.

## Security
Only use the Supabase publishable/anon key in the browser. Never paste a service-role key into the app or commit it to GitHub. Use a strong password. This starter stores the project URL/key in the browser's local storage.
