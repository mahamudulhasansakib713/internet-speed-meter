# Internet Speed Test

A free, no-install, browser-based internet speed test — download, upload, and ping (ms).

Live site: https://mahamudulhasansakib713.github.io/internet-speed-meter/

## Updating the site (GitHub Pages)

1. Replace `index.html`, `robots.txt`, and `sitemap.xml` in the `internet-speed-meter` repo with these updated versions.
2. Commit and push to the `main` branch — GitHub Pages will redeploy automatically within a minute or two.
3. No other setup is needed; the site is already configured for this repo's Pages URL.

## Getting it ranked on Google

- Add the site in Google Search Console (search.google.com/search-console) if you haven't already, and verify ownership.
- Submit `sitemap.xml` under the Sitemaps section.
- Use URL Inspection and click "Request Indexing" for the homepage.
- New sites typically take anywhere from a few days to a few weeks to start appearing in search — that's normal.
- Adding more original text content over time (a blog post, tips page, etc.) helps rankings, since Google indexes based on text content.

## How it works

The test talks directly from the browser to speed.cloudflare.com to measure ping, download speed, and upload speed — no backend server required, so static hosting on GitHub Pages is all it needs.
