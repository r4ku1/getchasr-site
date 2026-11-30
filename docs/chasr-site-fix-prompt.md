# Chasr landing page · fix prompt (v2)

> Paste this into Claude (or Lovable / Claude Code) together with the current page (the artifact link or the HTML file). Fill in the `[BRACKETS]` first. Anything you leave blank stays as a placeholder.

---

You are editing an existing single-file landing page for **Chasr**, a done-for-you missed-call service for GTA plumbers and HVAC contractors. **Keep everything that already exists exactly as it is:**
- design, colours, fonts and layout
- the hero headline and sub-line
- the animated phone mock-up
- the calculator logic
- the pilot cards
- the existing FAQ answers
- the footer disclaimer
- the reveal animations
- the reduced-motion handling

Only make the changes listed below. Do not add sections, testimonials, logos, reviews, ratings or any results that aren't written here. Do not change the colour tokens.

## 0. Fill-in values (top of the script)

```js
const DEMO_NUMBER   = "[+1XXXXXXXXXX]";        // tel: link
const DEMO_DISPLAY  = "[(XXX) XXX-XXXX]";
const CALENDLY_URL  = "[https://calendly.com/...]";
const CONTACT_EMAIL = "[hello@chasr.ca]";
const TEXT_NUMBER   = "[+1XXXXXXXXXX]";        // NEW: Rakul's cell, for sms: links
const TEXT_DISPLAY  = "[(XXX) XXX-XXXX]";      // NEW
const FOUNDING_TAKEN = 0;                      // NEW: update by hand when a founding client signs
```

- If a value is empty, keep the current fallback behaviour: scroll to the section, never a broken link.
- Wire the `[YOUR PHONE]` and `[YOUR EMAIL]` placeholders in "Who we are" to these constants (`tel:` + `sms:` + `mailto:`) instead of leaving them as hard-coded text.

## 1. Head / meta
- `<title>`: `Chasr — Never miss a job call | GTA plumbers & HVAC` (remove "(Copy)").
- Move the inline `document.documentElement.classList.add("js")` script inside `<head>`.
- Add link-preview tags:
  - `og:title` = "Chasr — Never miss a job call"
  - `og:description` = "When you miss a call, our AI receptionist answers, gets the job details and texts them to you in about 30 seconds. Free 21-day pilot for GTA plumbers & HVAC."
  - `og:type` = website
  - `twitter:card` = summary_large_image
  - `og:image` = `[OG IMAGE URL 1200x630]`

## 2. Personalised links for cold-call follow-ups
Read URL parameters `b` (business name), `n` (owner first name) and `a` (area), e.g. `?b=Mario%27s%20Plumbing&n=Mario&a=Brampton`. All three are optional.

- Sanitise them: `textContent` only, max 40 characters each, strip `< > " '`.
- **If `b` is present:**
  - The hero pill text becomes `BUILT FOR {B}` (uppercase, keep the green dot).
  - Add one line above the H1 in `--label` colour, 15px: `Hey {n}, here's the demo Rakul mentioned.` Leave out "{n}, " if `n` is missing.
- **If `a` is present,** the phone mock caller reads `Unknown · {a}` instead of `Unknown · Mississauga`.
- With no parameters, the page looks exactly like it does now.

## 3. "Text us" everywhere it matters
Add an `sms:` button wherever a busy owner might want to reply. Use `sms:{TEXT_NUMBER}?&body=PILOT` (works on iPhone and Android).

- **Hero CTA row:** keep `Call our demo line →` as primary. Replace the second button with `Text Rakul` (ghost) → sms link. Move `Book a free 15-min call` to a plain text link under the buttons: `Prefer to book a time? Pick a slot →`.
- **Mobile sticky bar:** `Call demo` (primary) + `Text us` (ghost, sms link).
- **Final CTA band:** `Call the demo line →` (primary) + `Text Rakul` (ghost). Under them, a small text link: `or book a 15-min call`.
- **Note under the hero CTAs**, replacing the current note: `Call it like a customer with a leak. It'll take your details, just like it would for your shop.`
- Don't promise a text to the caller anywhere on the page.

## 4. Remove the stat strip
Delete the `~30s / 24/7 / 21` strip section entirely. The "~30 seconds" claim stays in the hero sub-line and the flow card only.

## 5. Calculator additions
- Under the "Missed calls per week" slider, add `<small>`: `Count only new customers, not suppliers or family.`
- Below the result, add a payback line, live-updated: `One caught job ({$job value}) covers {N}% of your month.`
  - `N = round(jobValue / 199 * 100)`.
  - If N ≥ 100, show `One caught job ({$value}) pays for your whole month.` with the phrase `pays for your whole month` in `--lavender`.

## 6. Who we are
- Body copy: `We're Rakul and Abi, two engineering students at Toronto Metropolitan University. We built Chasr because good trades lose jobs every day to a phone that rang while their hands were full. We answer our own phones. Text us anytime.`
- Replace the initial circles with `<img>` photos when they exist: `[PHOTO URL RAKUL]`, `[PHOTO URL ABI]`, 88px, `object-fit:cover`. Keep the initials as the fallback via `onerror`.
- Contact line: `Text {TEXT_DISPLAY} · {CONTACT_EMAIL} · Toronto, ON`, with live links.

## 7. Founding spots counter (the `.spots` styles already exist)
Add this markup directly above the pricing cards:

```html
<div class="spots">
  <span class="lbl">Founding spots</span>
  <span class="icons"><!-- 5 chevron SVGs; filled violet = taken, 25% opacity = open --></span>
  <span class="left"><b>{5 - FOUNDING_TAKEN} of 5</b> still open</span>
</div>
```

Render it from `FOUNDING_TAKEN`. When it reaches 5, change the text to `All founding spots are taken.` and grey out the founding card's button.

## 8. Pricing cards
- **Founding card list, in this order:**
  - Locked in for 12 months
  - $0 setup
  - No contract, cancel anytime
  - 100 AI-answered calls a month included, then $1 per call
  - Monthly report
  - Local support from people in the GTA
  - 21-day free pilot first
- **Under both cards,** add one centred line (14px, `--body`): `No card needed for the pilot. We text you before you ever go past 100 calls in a month.`

## 9. FAQ: add 4 questions (keep the existing 6, insert these after "Do I need a new phone number?")
1. **Do I have to set anything up?** About 10 minutes on the phone with us. We tell you your services and area, then walk you through turning on call forwarding with your carrier. We do the rest.
2. **Does it book the job for me?** No. It takes the message, gets the details and flags how urgent it is. You call back and book it yourself, so nothing gets scheduled without you.
3. **Will my family or suppliers get the AI?** Only if you don't pick up. We can add numbers you never want answered, and those calls go straight to your voicemail like before.
4. **Do spam calls count toward my 100?** Robocalls and hang-ups under 10 seconds don't count. Only real conversations do.

## 10. Hear-it section (no-call proof)
Inside `#how`, under the "Call the demo line" card, add a second card titled `Can't call right now? Listen to one.`

- Body: `A 40-second recording of a real call to our demo line.`
- Use `<audio controls preload="none" src="[DEMO CALL AUDIO URL]">`, styled to full width.
- **If the URL is empty,** hide this card entirely.
- Below the audio, an image `[SCREENSHOT OF THE TEXT IT SENT]` (max-width 320px, radius 16px), shown only if the URL is set.

## 11. Readability
- Raise every 12–12.5px grey text (phone label, calculator `small`, footer disclaimer, field hints) to **14px** and at least **72% white**.
- Keep the 11px "Chasr · just now" inside the phone mock as it is.
- No body text below 14px anywhere.

## 12. Privacy page
Make `#privacy` a real section, hidden by default. Show it when `location.hash === "#privacy"` and hide the rest of `<main>`, with a "← Back to Chasr" link that clears the hash. Content:

- H2: `Privacy`
- Paragraph 1: `Chasr answers missed calls for the businesses that hire us. When we answer, the AI tells the caller it's an assistant and that the call is recorded. We collect only what's needed to pass the job on: the caller's name, phone number, the problem they describe, their postal code or area, and the call recording.`
- Paragraph 2: `That information goes only to the business the caller was trying to reach. We don't sell it, share it or use it for marketing. Recordings and job details are stored with our service providers [LIST: e.g. Retell, Twilio, Airtable] and kept for [X] days, then deleted.`
- Paragraph 3: `To see, correct or delete anything we hold about you, email {CONTACT_EMAIL}. We follow Canada's privacy law (PIPEDA).`
- Small line: `Last updated [DATE].`

## 13. Analytics hooks (no vendor lock-in)
Add `data-track="demo_call" | "text_us" | "book_call" | "founding_claim"` to the matching buttons. Add one small function that, if `window.plausible` exists, calls `plausible(name, {props:{src: params.get('src')||'direct'}})` on click.

## 14. Acceptance check
- With no URL parameters and empty constants, the page looks like today, minus the stat strip, and no link is broken.
- With `?b=Mario%27s%20Plumbing&n=Mario&a=Brampton`, the pill, greeting line and phone caller all personalise.
- On a 375px screen:
  - no horizontal scroll
  - the sticky bar shows "Call demo" and "Text us"
  - every button is at least 44px tall
- `#privacy` opens the privacy view, and Back returns to the page.
- Lighthouse accessibility is 95 or higher.
