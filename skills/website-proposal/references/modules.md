# Approved wording: cards and stack rows

These blocks were written and approved for the Tandem Metal proposal (December 2026). Reuse the wording as is, and change only the parts in {{braces}} or the client-specific details noted. Keep Mike's voice: plain words, no em dashes, no hype.

Card order in the grid: Website, Quote form, Spam protection (wide), then any optional cards, then Search engines (wide) last. With an odd number of normal cards, the last one sits alone in its row; that's fine.

## Standard cards (every proposal)

### Website

```html
<div class="card">
  <h3>Website</h3>
  <ul>
    <li>{{PAGE_LIST: e.g. "A page for each service, plus About, Gallery and Contact/Quote."}}</li>
    <li>Written and organized for {{TARGET_CUSTOMERS}}.</li>
    <li>A frequently asked questions section answering what your {{customers|buyers|clients}} ask most. It also helps AI search tools like ChatGPT find and recommend you.</li>
  </ul>
</div>
```

### Quote form

Always "built to your specifications". Never list form fields: the client decides them later, in the questionnaire. If the client's main action isn't a quote (booking, enquiry), rename "quote" to fit, e.g. "Contact form", "booking request".

```html
<div class="card">
  <h3>Quote form</h3>
  <p>Built to your specifications, collecting the information you want from new inquiries. When someone sends a quote request:</p>
  <ul>
    <li>They get a confirmation email right away.</li>
    <li>Their details are saved to a Google Sheet you own.</li>
    <li>You get an email right away too.</li>
  </ul>
</div>
```

### Spam protection (wide)

Mike chose this exact paragraph, with the Learn more link to Cloudflare's docs. Don't expand it.

```html
<div class="card wide">
  <h3>Spam protection</h3>
  <p>Your quote form is protected by Cloudflare Turnstile, a free replacement for CAPTCHA. It runs quiet checks in the visitor's browser to tell people from bots, so your customers never solve puzzles or pick images. At most, a suspicious visitor ticks one checkbox. <a href="https://developers.cloudflare.com/turnstile/">Learn more</a></p>
</div>
```

### Search engines, AI search, speed and accessibility (wide, last)

```html
<div class="card wide">
  <h3>Search engines, AI search, speed and accessibility</h3>
  <ul>
    <li><strong>SEO:</strong> built so Google understands what you do, where you are and who you serve.</li>
    <li><strong>AI search (AEO and GEO):</strong> structured so tools like ChatGPT, Google's AI answers and Perplexity can find you and recommend {{BUSINESS_SHORT}}.</li>
    <li><strong>Speed:</strong> pages load fast on phones and desktops.</li>
    <li><strong>Accessibility:</strong> works with screen readers and keyboards.</li>
  </ul>
</div>
```

## Optional cards (only when the client needs them)

### Your admin panel

Include when the client wants to update something themselves (certificates, menus, prices, team, events). Name the thing they update.

```html
<div class="card">
  <h3>Your admin panel</h3>
  <ul>
    <li>A simple login at your website's /admin.</li>
    <li>{{WHAT_THEY_UPDATE: e.g. "When a certificate renews, you upload the new PDF and update the date."}} Click Publish and the site updates in about a minute.</li>
    <li>Every change is saved with a history, so anything can be undone.</li>
  </ul>
</div>
```

### Certifications (downloadable documents)

For businesses that hold certificates buyers check (ISO, ITAR, licenses, insurance). Name their real certificates. Only say their current PDFs can't be read as text if you checked and that's true.

```html
<div class="card">
  <h3>Certifications</h3>
  <ul>
    <li>Each certificate ({{CERT_NAMES}}, and any you add later) gets its own section on a Certifications page, showing the certificate name, issuing body, expiry date and a "Download PDF" button.</li>
    <li>Each certificate's key details are also shown as text on the page, so Google and AI search tools can read them.</li>
  </ul>
</div>
```

### Photo gallery (moving photos from somewhere else)

For photos on Flickr, Facebook, Google Drive, an old site, etc. Name the source.

```html
<div class="card">
  <h3>Photo gallery</h3>
  <ul>
    <li>I'll pull your photos from {{SOURCE}} and we'll pick the ones that fit the new site best.</li>
    <li>Each photo gets compressed so it loads fast, described for search engines and screen readers, and hosted on your site.</li>
    <li>Visitors stay on your site instead of leaving for {{SOURCE}}.</li>
  </ul>
</div>
```

### Google reviews

Pulled from the public listing through the Google Places API (up to 5 reviews, chosen by Google). No Google Business Profile access is needed, so never ask the client for it.

```html
<div class="card">
  <h3>Google reviews</h3>
  <ul>
    <li>Reviews from your Google listing show on the site and refresh daily.</li>
  </ul>
</div>
```

### Anything else the client asked for

Write a new card in the same shape: short h3, two or three plain bullets saying what they get and why it helps them. Say what it does for the client, not how it's coded.

## "How it's built" rows

Always include the first four. Add the optional rows only when the matching feature is in the proposal.

```html
<tr><td>Astro</td><td>Lean, fast web pages built for search engines</td></tr>
<tr><td>Cloudflare Pages</td><td>Hosting on one of the largest networks in the world, at no monthly cost</td></tr>
<tr><td>GitHub</td><td>Every change to your site is saved and tracked, and goes live automatically</td></tr>
<tr><td>Google Sheets and Gmail</td><td>Quote requests land in a spreadsheet you own, with emails sent instantly</td></tr>
<tr><td>Cloudflare Turnstile</td><td>Spam protection with no puzzles for your customers</td></tr>
```

Optional:

```html
<tr><td>Google Places</td><td>Your latest Google reviews, refreshed daily</td></tr>
```

(The admin panel runs on GitHub, so it needs no extra row.)

## Build step text (process step 4)

List what gets built: "I build the site and the quote form." Add "and your admin panel" when that card is included, e.g. "I build the site, the quote form and your admin panel."
