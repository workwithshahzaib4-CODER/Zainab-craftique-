<div align="center">

# Zainab Craftique

**Handmade resin art, nikah and wedding pieces, keychains and custom gifts.**

A fast, animated, mobile-first store website with a live database and WhatsApp ordering.

`HTML` · `CSS` · `JavaScript` · `Supabase` · `GitHub Pages`

</div>

---

## Features
- **Shop** with categories, search, photo quick view and a saved list (♡)
- **Enquiry cart** that sends the whole order, with a reference number, to WhatsApp
- **Track order** by name, mobile number and reference, answered on WhatsApp
- **Custom, Bulk, Workshop and Order forms**, each with a WhatsApp fallback
- **Pages:** Nikah, Gallery, Videos, Reviews, About, Contact, FAQ, Care guide, Journal, How to order, Delivery, Gift combos, Gift finder, Offers, Behind the scenes, Meet the maker, Privacy
- **Owner panel** to manage products, photos, videos, reviews, posts, text and the orders inbox
- **Animations:** opening curtain, scroll progress, card tilt, heart burst, confetti, page transitions (calmer when "reduce motion" is on)
- **Mobile first:** checked at 320, 360, 390 and 768 pixel widths, with large tap targets

## Files
| File | Purpose |
|------|---------|
| `index.html` | The whole website (single file) |
| `supabase.sql` | Database tables and security rules |
| `404.html` | Friendly page for wrong links |
| `robots.txt`, `sitemap.xml` | Help search engines find the site |
| `LICENSE` | Terms of use |
| `SECURITY.md` | How to report a problem safely |
| `CHANGELOG.md` | What changed and when |
| `.nojekyll` | Makes GitHub Pages serve the site as it is |

## Setup
1. Go to [supabase.com](https://supabase.com) and create a free project.
2. Open **SQL Editor**, paste all of `supabase.sql`, replace `OWNER_EMAIL_HERE` with the owner's email (every place), and run it.
3. Open **Authentication > Users > Add user**, use the same email and a strong password, and tick auto-confirm.
4. Open **Authentication > Sign In / Providers** and turn **off** "Allow new users to sign up".
5. Open **Project Settings > API** and copy the **Project URL** and the **anon public key**.
6. In `index.html`, find `window.SITE_CONFIG` near the top and replace the two values:

   ```js
   window.SITE_CONFIG={supabaseUrl:'https://xxxx.supabase.co',supabaseKey:'your anon public key'};
   ```

   The anon key is meant to be public. Never put the `service_role` key in the website.
7. Upload all files to a GitHub repo, then **Settings > Pages**, branch `main`, folder `/ (root)`.

If the site address changes (for example a custom domain), update the web address in `robots.txt` and `sitemap.xml`.

## Using it
Open the site, scroll to the footer and tap **Owner login**. Visitors see updates live.

## License and ownership
Copyright (c) 2026 **Shahzaib Khan** (PIXEL.STUDIO). All rights reserved.
The website was built for **Zainab Craftique**, who may run it as her store. The brand name, logo and product photos belong to Zainab Craftique. Copying or reusing the code is not allowed without written permission. See [LICENSE](LICENSE).

## Credits and contact
Website by [Shahzaib Khan](https://www.instagram.com/isheshahzaib), Senior Frontend Developer at [PIXEL.STUDIO](https://www.instagram.com/_perfect._.pixel_).
Website help: +91 93726 54780 · workwithshahzaib4@gmail.com
