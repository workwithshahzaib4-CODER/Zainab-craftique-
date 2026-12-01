# Zainab Craftique website

Static website with a live Supabase database (products, gallery, videos, reviews, journal, site text and customer orders).
Built by Shahzaib Khan, Senior Frontend Developer at PIXEL.STUDIO.

## 1. Create the database (free)
1. Go to supabase.com, sign up, and create a new project.
2. Open **SQL Editor**, paste everything from `supabase.sql`, replace `OWNER_EMAIL_HERE` with your email (every place), and run it.
3. Open **Authentication > Users > Add user**, enter the same email and a strong password, and tick auto-confirm.
4. Open **Authentication > Sign In / Providers** and turn **off** "Allow new users to sign up".
5. Open **Project Settings > API** and copy the **Project URL** and the **anon public key**.

## 2. Connect the website
Open `index.html`, find `window.SITE_CONFIG` near the top, and replace the two values:

    window.SITE_CONFIG={supabaseUrl:'https://xxxx.supabase.co',supabaseKey:'your anon public key'};

The anon public key is meant to be public. Never put the `service_role` key in the website.

## 3. Put it online
Upload `index.html` to a GitHub repo, then **Settings > Pages**, branch `main`, folder `/ (root)`.

## 4. Use it
Open your site, scroll to the footer and tap **Owner login**. After signing in you can add products, photos, videos, reviews and posts, edit text, and read the orders inbox. Visitors see updates live.
