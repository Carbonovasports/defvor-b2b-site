# DEFVOR B2B Independent Site — ACCIO Deployment Guide

## 1. Package purpose
This is a deployment-ready **static B2B website framework** for DEFVOR, focused on carbon fiber safety helmets, OEM/ODM inquiries, SEO, GEO, AEO and AI discoverability.

## 2. Main pages
- `index.html` — Home / primary lead-generation landing page
- `products.html` — Product category page
- `product-carbon-full-brim.html` — flagship product detail template
- `oem-odm.html` — OEM/ODM conversion page
- `capabilities.html` — factory/manufacturing page
- `quality.html` — quality / testing / standards page
- `resources.html` — SEO/AEO/GEO content hub
- `article-carbon-fiber-guide.html` — pillar article template
- `about.html` — brand + manufacturer story
- `contact.html` — RFQ form
- `robots.txt`, `sitemap.xml`, `llms.txt` — search/AI discovery files

## 3. Before public launch — MUST replace
1. **Domain**: current canonical URLs use `https://www.defvor.com/`. If your final domain differs, global-replace it in all HTML, sitemap and robots.
2. **Email**: `sales@defvor.com` is a placeholder until the mailbox exists.
3. **WhatsApp / phone**: connect your actual business number.
4. **RFQ form backend**: the current form is UI-only. ACCIO should connect it to email, CRM, Formspree, serverless function or your preferred endpoint.
5. **Factory images**: replace graphic placeholders with real production photos.
6. **Product images**: SVG helmet illustrations are placeholders. Replace them with real, optimized WebP/AVIF product photography.
7. **Certificates**: only publish model-specific ANSI/EN/CE claims when the final product has valid supporting reports/certificates.
8. **Legal pages**: have the final Privacy Policy and Terms reviewed before launch.

## 4. ACCIO deployment prompt
> Deploy the attached static website package as the DEFVOR B2B independent site. Preserve the folder structure and all internal links. Use `index.html` as the homepage. Keep the existing responsive CSS and JavaScript. Do not convert the site into a retail checkout store. The primary conversion goal is B2B RFQ/inquiry. Connect the contact form to our business email/CRM, add our real WhatsApp number, replace placeholder factory/product images with the supplied real assets, and keep SEO files (`robots.txt`, `sitemap.xml`, `llms.txt`) at the domain root. Preserve JSON-LD structured data and canonical tags. Do not publish unverified certification claims. Optimize images to WebP/AVIF while preserving originals as needed. Ensure mobile Lighthouse performance and accessibility are strong.

## 5. SEO / GEO / AEO architecture already included
- Descriptive page titles + meta descriptions
- Canonical tags
- Open Graph / Twitter metadata
- Organization, Website, Product, Article, FAQ and Contact structured data
- Semantic H1/H2 page hierarchy
- Search-intent landing pages
- Buyer FAQs
- Technical caution around carbon fiber electrical conductivity
- `robots.txt`
- `sitemap.xml`
- `llms.txt`
- Resource hub and pillar-content structure

## 6. Next recommended pages after deployment
1. `/carbon-fiber-cap-style-hard-hat.html`
2. `/type-ii-safety-helmet-manufacturer.html`
3. `/custom-safety-helmet-manufacturer.html`
4. `/carbon-fiber-hard-hat-vs-fiberglass.html`
5. `/type-i-vs-type-ii-safety-helmet.html`
6. `/ansi-z89-1-safety-helmet-guide.html`
7. `/en397-vs-ansi-z89-1.html`
8. `/how-carbon-fiber-hard-hats-are-made.html`
9. `/oem-safety-helmet-sourcing-checklist.html`
10. model-specific case studies / test evidence pages

## 7. Recommended analytics after deployment
- Google Search Console
- GA4 or privacy-compliant equivalent
- Microsoft Bing Webmaster Tools
- Conversion tracking for: RFQ submit, WhatsApp click, email click, sample request, spec-sheet download

## 8. Brand note
The supplied DEFVOR logo is included as provided by the user. The website uses a cropped wordmark for the header and the full image as the source asset. Formal trademark clearance should still be completed before large-scale brand rollout.
