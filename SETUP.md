# Running your own copy of the instructions page

This guide reproduces `instructions.html` (the step-by-step page with checkboxes) together with
its live dashboard `progress_admin.html`. The instructions page reports progress to two places:

| What | Where it goes | Who sees it |
|---|---|---|
| Live checkbox progress, submitted URLs | Supabase database | You, on `progress_admin.html` |
| Step-completion events, page views | Google Analytics 4 | You, in Google Analytics |

Copying the repo gives you the pages, but they still point to the **original** Supabase project
and Analytics property. Follow the steps below to point them at your own.

---

## 1. Copy the repository

1. Sign in to GitHub, open <https://github.com/otoubia/homepage>, click **Fork** → **Create fork**.
2. In your copy, open the **Actions** tab and click **"I understand my workflows, go ahead and enable them."**
3. Go to **Settings → Pages**, and under **Source** choose **GitHub Actions**.
   Every commit to `main` now publishes the site at `https://<your-username>.github.io/<repo-name>/`.
4. Delete the files you don't need (open each file → **⋯** menu → **Delete file** → **Commit changes**):
   `instructions_ceo.html`, `index.html` (the original owner's homepage), `test.html`, `llms.txt`,
   `sitemap.xml`. Keep `instructions.html`, `progress_admin.html`, `.github/`, `.nojekyll`,
   `supabase_setup.sql` and this file.

## 2. Create the database (Supabase, free tier)

1. Create an account at <https://supabase.com> and click **New project**. Choose any name, a
   database password (save it), and a region near your users. Wait ~2 minutes for it to start.
2. Open **SQL Editor → New query**, paste the full contents of [`supabase_setup.sql`](supabase_setup.sql),
   and click **Run**. You should see "Success. No rows returned."
3. Open **Project Settings → API** (or **Data API**) and copy the **Project URL**,
   e.g. `https://abcdefghijkl.supabase.co`.
4. Open **Project Settings → API Keys → Legacy API keys** and copy:
   - the **`anon` / public** key (starts with `eyJ…`). It goes in the page; it is safe to publish,
     because the database rules only let it add rows, never read them.
   - the **`service_role` / secret** key. **Never put it in any file.** You paste it into the
     dashboard page in your own browser only.

   Use the legacy `anon` key rather than the newer `sb_publishable_…` key: the page sends the key
   as a Bearer token, which needs the JWT-style key.

## 3. Create the Google Analytics tracker

1. Go to <https://analytics.google.com>, click **Admin (gear) → Create → Property**, and complete the steps.
2. When asked for a data stream, choose **Web**, enter your site URL
   (`https://<your-username>.github.io`), and create the stream.
3. Copy the **Measurement ID** shown (format `G-XXXXXXXXXX`).

## 4. Put your values into the files

Edit these files in your copy (on GitHub: open the file → pencil icon → make the change →
**Commit changes**). Ctrl+F / Cmd+F in the editor finds each value.

| File | Find | Replace with |
|---|---|---|
| `instructions.html` | `G-XR89LRN5Y1` (3 times, top of file) | your Measurement ID |
| `instructions.html` | `https://isrcwhckbwrsqijpstvq.supabase.co` | your Project URL |
| `instructions.html` | the long value after `SUPABASE_ANON_KEY = '` | your `anon` key |
| `progress_admin.html` | `https://isrcwhckbwrsqijpstvq.supabase.co` | your Project URL |

Keep the quote marks around each value. After committing, wait about a minute for the
**Actions** tab to show a green check.

`instructions.html` is large because the step screenshots are embedded in it; the GitHub editor
can be slow but works. You may also want to change the text, the Columbia Business School logo
and colours, and the screenshots.

## 5. Check it works

1. Open `https://<your-username>.github.io/<repo-name>/instructions.html` and tick a step.
2. Open `…/progress_admin.html`, paste your **`service_role` / secret** key, and click
   **Open dashboard**. Set the **Page** menu to **Students** (it starts on "CEO", which you won't use).
   You should appear as one participant with that step ticked.
   The key is stored only in that browser; click **Forget key** on shared computers.
3. In Google Analytics, open **Reports → Realtime**: you should see your visit and a
   `step1_complete` event.

The custom events sent are `step1_complete` … `step8_complete`, `orientation_complete` and
`url_submitted`. To track them as conversions, mark them under **Admin → Events → Mark as key event**
once they first appear (this can take up to 24 hours).

## Viewing submitted URLs

In Supabase, open **Table Editor → `submissions`** (every URL shared) or **`participants`**
(one row per browser, with its steps and URL). The dashboard shows only people active in the last hour.

## Notes

- Free Supabase projects pause after a week with no activity. Open the project dashboard and
  click **Restore** before a session if it has been idle.
- Your QR code, if you make one, should point to your own `instructions.html` URL.
