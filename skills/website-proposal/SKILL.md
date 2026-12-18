---
name: website-proposal
description: Write a one-off website proposal for a Mike Haslam Solutions client and turn it into a branded PDF plus a short cover email. Covers gathering the client's details and reading their current site, writing the proposal in Mike's voice from approved wording (goal, process, what's included, how it's built, hosting, investment, next step), building the PDF with Mike's logo, colors and photo, checking every page, and keeping a project memory for the client. Use whenever Mike says "write a proposal for X", "new website proposal", "put together a proposal for this client", "proposal for a one-off site", "quote a website for X", "turn this into a proposal", or is preparing to pitch a website build to a business, even if he doesn't say "skill". Not for monthly retainers, SEO-only audits, or ecommerce/Shopify stores.
---

# Website proposal

Mike builds one-off websites for small businesses at a fixed price, hosted free on Cloudflare. This skill turns a conversation about a new client into a proposal Mike can send: a plain text version, a branded PDF, and a short cover email.

It was built from the Tandem Metal Products proposal (December 2026), which Mike approved after many rounds of edits. Those edits are baked in below, so follow them rather than rediscovering them. `references/example-tandem.md` is the finished example to match for tone and length.

## Before you start

- Read `~/.claude/voice.md`. The proposal is in Mike's voice: warm, plain words, quietly confident, no em dashes, no hype words (unlock, seamless, leverage, cutting-edge).
- Mike prefers email over calls. Don't promise calls or meetings anywhere.
- Ask follow-up questions one at a time, and only for things you can't find yourself.

## Step 1: Gather the client details

You need:

| Detail | Notes |
|---|---|
| Owner's full name | Goes in "Prepared for"; first name is used in the letter |
| Business name and short name | e.g. "Tandem Metal Products" and "Tandem" |
| Street address, city, state, zip | For "Prepared for" |
| Current website | Read it (use the web-fetch agent) for services, location, certifications, photos, what's missing |
| Who they want to attract | The customers the site should win |
| Who they don't want | Customers to screen out (Tandem: walk-ins wanting one small part). Say it in "The goal" |
| Extras they asked for | Admin panel, certificates, photo moving, Google reviews, anything else |

Pull what you can from the conversation and the current site first. Ask Mike only for what's still missing.

## Step 2: Start the project memory

In this project's memory folder (the auto-memory directory for the working folder), write a project memory file for the client (scope, what Mike promised, who to avoid, open questions for the owner) and add a line to MEMORY.md. Keep it updated as decisions land. Open questions for the client go in the memory under "goes in the questionnaire", not in the proposal.

## Step 3: Write the proposal text

Save it as `<Business> Proposal.md` in the project folder. Headings are in sentence case ("The goal", not "The Goal"), in the .md and the PDF alike. Use these sections, in this order:

1. **Header:** "Website Design and Development" as the title, "Proposal" under it, the date, "Prepared for" (owner, business, address) and "Prepared by" (Mike Haslam, Mike Haslam Solutions, Long Beach, CA, 562-897-0737, mike@mikehaslam.com).
2. **The goal:** thank the owner by first name, say who they want and who they don't, then one or two sentences on how the site does both.
3. **How we'll get there:** the five steps (Ideal customer profile, Copywriting, Design, Build, Launch), each with the owner's sign-off. The process order (persona, then copy, then design) is fixed.
4. **What's included:** the standard cards plus any optional ones, worded as in `references/modules.md`.
5. **How it's built:** the stack table, plain-language column only.
6. **Hosting:** free on Cloudflare; the only ongoing cost is their domain renewal.
7. **Investment:** standard terms (below).
8. **What I'll need from you:** a short questionnaire (requirements, plus topics that fit the business, plus a few questions about their best customers) and a few free accounts. Keep it light so the owner doesn't feel he has homework.
9. **Next step:** approve, pay the deposit, then Mike sends the questionnaire. Thank them by name.

Leave out, because Mike cut these from Tandem:
- **No "what's wrong with your current site" section.** The owner already knows.
- **No Timeline section.**
- **No list of quote form fields.** The form is "built to your specifications"; fields come from the questionnaire.
- **No request for Google Business Profile access.** Reviews come from the public listing.
- **No FAQ section in the proposal itself.** The FAQ is a feature of the website, listed in the Website card.
- **No CMMC or other certification advice** unless Mike asks for it.

### Standard investment terms

$1,450 one-time. $250 deposit to get started, $1,200 balance due at launch. No retainers, no monthly fees. Pay by Zelle to mike.emorn@gmail.com, open to other options. Unlimited revisions until they're happy. Small changes after launch are free, where a small change is anything up to an hour of Mike's time. Use these unless Mike gives different numbers for this client.

## Step 4: Build the branded PDF

1. Copy `assets/template.html` to `<project>/proposal-pdf/proposal.html`.
2. Fill every `{{...}}` placeholder from the proposal text. Paste the cards and stack rows from `references/modules.md`.
3. Run the build script. It copies the logo and Mike's photo next to the HTML, refuses to build if any placeholder is left, prints the PDF, and renders each page to PNG:
   ```bash
   ~/my-claude-skills/skills/website-proposal/scripts/build_pdf.sh "<project>/proposal-pdf/proposal.html" "<project>/<Business> Proposal - Mike Haslam Solutions.pdf" "<scratchpad>/pages"
   ```
4. Look at every page PNG. Fix these, then rebuild:
   - **A heading stranded at the bottom of a page.**
   - **A big gap** because a section that can't split (`class="keep"`, or the Investment box) jumped to the next page. Try in this order:
     - Remove `keep` from a long section before the gap so it can flow.
     - Trim spacing a little: section margins, `.sign` top margin, card padding.
     - Otherwise accept a partly empty page.
   - **The signature or "Next step" left alone on the last page.** Keep "Next step" together, and tighten spacing so it fits on the page before.

   Small spacing tweaks are fine. Keep the look itself (colors, fonts, header, cards).
5. Send the PDF to Mike with SendUserFile (`display: "render"`) where that tool exists. Otherwise give him the path.

The template's look is settled; keep it. Mike approved:
- **Layout:** a compact header on page 1, not a separate cover page.
- **Title size:** "Website Design and Development" at 30pt, "Proposal" smaller in orange underneath.
- **Logo:** the version without "Long Beach CA" under it.
- **Cream on every page:** set by `@page`.
- **His photo:** a 1-inch circle beside the signature, with no outline or shadow.

Don't add the photo elsewhere, put back the full-page cover, or enlarge the title.

Keep the .md and the .html in sync. When Mike asks for a change, make it in both, rebuild, check the page it landed on, and resend.

## Step 5: The cover email

Short and warm, using the business's full name, in this shape. Mike approved this exact wording for Tandem, including the closing line:

> **Subject:** Website proposal for {{Business}}
>
> Hi {{First name}},
>
> I enjoyed speaking with you about {{Business}} and where you want to take it. I've attached the proposal for the new website.
>
> Have a look when you get a chance, and let me know if you have any questions or want to change anything.
>
> Looking forward to working with you.
>
> Mike
> 562-897-0737

## After the proposal

Once the client approves, the next steps are the questionnaire, then the persona, then copywriting, then design. The build uses Astro 6 + Tailwind on Cloudflare Pages with GitHub. The form uses the `sheet-form` skill (Apps Script plus Turnstile). The admin panel, when included, is Sveltia CMS. Record these in the project memory so later sessions build what was promised.
