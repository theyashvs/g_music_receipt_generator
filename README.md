# G Music Official — Receipt Generator & Cloud Archive

Mobile-optimized payment receipt generator for **G Music Studio** (`G Music Official`), styled in the official black-and-gold studio invoice format.

## Features
- **Exact G Music Invoice Format**: Official logo, vinyl watermark, gold serif typography, Indian rupee formatting, and automatic amount-in-words conversion.
- **Auto-Incrementing Receipt Numbers**: Automatically increments starting from `#905` with optional manual override and duplicate-number warning.
- **Payment Modes**: Toggle between **Online · UPI** (with optional masked Transaction ID) and **Cash**.
- **Saved Receipts Archive**: Search, filter by payment mode, export to CSV, and re-download any past receipt as a high-DPI A4 PDF.
- **WhatsApp Sharing**: Native PDF share on mobile or one-click `wa.me` chat with formatted summary and cloud PDF link.
- **Supabase Free-Tier Cloud Storage**: Syncs receipt records and PDF files to Supabase (500 MB database + 1 GB storage).

## Quick Deploy (GitHub Pages / Cloudflare Pages / Netlify)
1. Enable **GitHub Pages** (`Settings -> Pages -> Deploy from a branch -> main / root`) or connect this repo to **Cloudflare Pages** / **Netlify**.
2. Open the **Cloud Storage** tab in the app, run `supabase-setup.sql` in your Supabase SQL Editor, and paste your Supabase Project URL and Anon Key.
