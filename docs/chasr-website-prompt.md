# Chasr · landing page build prompt

> Paste everything below this line into Lovable (or Claude Code). Before you paste, replace every `[BRACKETED]` item with the real value.

---

Build a single-page landing site for **Chasr**, a done-for-you missed-call service for plumbing and HVAC contractors in the Greater Toronto Area. When a contractor misses a call, Chasr's AI receptionist answers it, logs the job, and texts the owner a job summary within about 30 seconds, so the customer doesn't call the next plumber on Google.

**Stack:** React + Vite + TypeScript + Tailwind CSS + shadcn/ui, framer-motion for animation, lucide-react for icons. Put the colour tokens in `index.css` as HSL CSS variables.

**Document title:** `Chasr — Never miss a job call | GTA plumbers & HVAC`. `lang="en-CA"`.

**Aesthetic:** dark, precise, fast. Premium but plain-spoken, so it feels like a serious local firm rather than a crypto app. Structure follows a long-scroll consulting funnel: one big promise, a short demo, what you get, honest proof, the same CTA after every section.

**Signature (the one thing people remember):** a live phone mock-up in the hero. A call comes in, it is missed, the AI answers, and a violet text bubble with the job summary slides onto the screen while a timer counts `0:00 → 0:28`. It loops every 9 seconds.

**Fidelity:** build exactly what is specified. Do not add sections, cards, badges, stats, testimonials or decorations that aren't listed.

---

## 1. Colour tokens (exact)

```css
:root{
  --void:#05050F;      /* page background */
  --night:#1B1640;     /* cards, panels */
  --night-2:#120F2E;   /* alternate section background */
  --line:rgba(196,181,253,0.14);  /* hairline borders */
  --violet:#8B5CF6;    /* primary buttons, chevrons, key numbers ONLY */
  --lavender:#C4B5FD;  /* accent words in headlines, eyebrows */
  --fg:#FFFFFF;
}
html,body{background:#05050F;color:#fff}   /* FIRST CSS rule: no white flash */
```

**Text hierarchy:**
- Headlines: white at 100%
- Body copy: white at 78% (never lavender for body text, because it fails contrast)
- Labels: white at 55%

Violet appears on three things only: primary buttons, the chevron logo, and big numbers.

## 2. Fonts

Load: `https://fonts.googleapis.com/css2?family=Plus+Jakarta+Sans:wght@600;700;800&family=Inter:wght@400;500;600&display=swap`

| Role | Font | Used on |
|---|---|---|
| Display | Plus Jakarta Sans 800, tracking -0.035em, line-height 1.02 | H1, H2, big numbers |
| Wordmark | Plus Jakarta Sans 700, lowercase `chasr`, tracking -0.02em | Logo |
| Body / UI | Inter 400/500/600 | Paragraphs, nav, buttons |
| Eyebrows | Inter 600, 12px, uppercase, tracking 0.22em, colour `--lavender` | Section labels |

## 3. Logo (inline SVG, exact)

Three forward chevrons in a row that fade from lavender to violet, then the wordmark `chasr` 10px to the right.

```html
<svg width="34" height="22" viewBox="0 0 34 22" aria-hidden="true">
  <path d="M2 3l8 8-8 8"  fill="none" stroke="#C4B5FD" stroke-width="3.2" stroke-linecap="round" stroke-linejoin="round" opacity=".55"/>
  <path d="M12 3l8 8-8 8" fill="none" stroke="#A78BFA" stroke-width="3.2" stroke-linecap="round" stroke-linejoin="round" opacity=".8"/>
  <path d="M22 3l8 8-8 8" fill="none" stroke="#8B5CF6" stroke-width="3.2" stroke-linecap="round" stroke-linejoin="round"/>
</svg>
```

Use the same chevrons as the favicon: a violet set on a `#05050F` rounded square.

## 4. Global look

- **Hero glow:** a `radial-gradient(60% 50% at 20% 0%, rgba(139,92,246,0.28), transparent 70%)` behind the hero, plus a second one at `85% 30%` with alpha 0.12.
- **No background video.** It has to load fast on a phone over LTE.
- **Cards:**
  - `background:var(--night)`, `border:1px solid var(--line)`, `border-radius:20px`, padding 28px
  - Hover: border goes to `rgba(139,92,246,0.45)` and the card lifts `translateY(-2px)` over 200ms
- **Primary button:**
  - `background:#8B5CF6`, white Inter 600 at 16px, padding `16px 26px`, radius 12px
  - `box-shadow:0 10px 30px -8px rgba(139,92,246,0.65)` (glow blur no larger than 30px)
  - Hover: brightness 1.08, and the arrow moves 3px right
- **Secondary button:** transparent, 1px border in `var(--line)`, white text.
- **Section spacing:** padding `clamp(72px,10vw,128px) 0`. Container max-width 1120px with 24px side padding.
- **Reveal animation:**
  - Each section fades up 16px over 0.6s with `cubic-bezier(0.22,1,0.36,1)` when it is 20% in view, and only once.
  - Children are staggered: `delay = i*0.08s`.
- **Reduced motion:** honour `prefers-reduced-motion`. Show final states, and keep the phone mock-up on its last frame.

## 5. Sections, in order

### 5.1 Nav (sticky)
- Height 72px, background `rgba(5,5,15,0.7)` with `backdrop-filter:blur(12px)`, and a bottom hairline once the page is scrolled.
- **Left:** the logo.
- **Right on desktop:**
  - text link `How it works` (anchor to #how)
  - text link `Pricing` (anchor to #pricing)
  - a small primary button `Call the demo line`, which is a `tel:[DEMO NUMBER]` link
- **Mobile:** logo plus the demo button only. No hamburger menu.

### 5.2 Hero
Two columns on desktop: copy 55%, phone 45%. Stacked on mobile, with the phone underneath the copy.

**Copy column:**

- **Eyebrow pill:** `FOR GTA PLUMBERS & HVAC`. A pill with a 1px `var(--line)` border, 8px × 14px padding, fully rounded.
- **H1 (two lines):**
  - Line 1: `Every missed call answered.`
  - Line 2: `Every job texted to you in 30 seconds.`
  - The words `texted to you in 30 seconds.` are in `--lavender`.
  - Size `clamp(40px,6vw,72px)`.
- **Sub:** `You're under a sink. The phone rings. Chasr picks up, gets the job details, and texts them to you before they call the next guy.` Inter 18–20px at 78% white, max-width 34ch.
- **Primary CTA:** `Call our demo line →` linking to `tel:[DEMO NUMBER]`.
- **Secondary CTA:** `Book a free 15-min call` linking to `[CALENDLY URL]`.
- **Note line under the buttons:** `Let it ring out. Hang up. Watch what the owner gets.` 14px at 55%.

**Phone column (the signature):**

- **Frame:** a phone outline 300 × 600px, radius 44px, `background:#0B0920`, 1px border `rgba(255,255,255,0.08)`, and the hero glow behind it. Inside is a status bar (`9:41`), then a messages screen.
- **Animation loop (framer-motion, 9s cycle):**

  | Time | What happens |
  |---|---|
  | 0.0s | Incoming-call card: "Unknown · Mississauga" with a pulsing green ring |
  | 1.2s | The card flips to "Missed call" in red |
  | 2.0s | Small grey line: "Chasr is answering…" with an animated 3-dot typing indicator |
  | 4.5s | A violet message bubble springs in from below (stiffness 260, damping 22) with the text below |
  | 8.0s | Hold |
  | 9.0s | Fade, then restart |

  Bubble text, verbatim:
  ```
  🔧 New job — HOT
  Burst pipe, basement flooding
  Sarah M. · (647) 555-0182
  Postal: L5B · Wants someone today
  Tap to call back
  ```
  Use the 🔧 only inside this mock-up bubble, nowhere else on the page.
- **Timer chip:** top-right of the phone, monospaced Inter 600, counting `0:00` to `0:28` in step with the loop.
- **Label under the phone:** `Example text. Names and numbers are made up.` 12px at 40%.

### 5.3 Three numbers strip
Three columns with hairline dividers. Each has a big number (Plus Jakarta Sans 800, 48px, violet) and a label (Inter 15px, 70%).

| Number | Label |
|---|---|
| `~30s` | from missed call to a text on your phone |
| `24/7` | nights, weekends, holidays, your busiest Saturday |
| `$0` | setup for our founding clients |

Do not add any other stats.

### 5.4 How it works (id="how")

**Header:**
- Eyebrow: `HOW IT WORKS`
- H2: `Two steps. Takes 60 seconds.`

**Step 1 card (full width):**
- Number `1` in a violet circle, then the title `Watch a real missed call get caught`.
- Under it, a 16:9 `<video controls playsinline preload="none" poster="[POSTER IMAGE URL]" src="[VIDEO URL]">` with radius 16px.
- Caption: `45 seconds. Captions on. No sound needed.`
- **If the video URL is empty,** show the poster area as a `--night` panel with a centred play icon (lucide `Play`) and the text `Demo video coming soon`. Do not break the layout.

**Step 2 card:**
- Number `2`, then the title `Try it yourself`.
- Body: `Call [DEMO NUMBER], let it ring out, and hang up. Our AI receptionist answers like it would for your shop.`
- Primary button: `Call the demo line →`.

### 5.5 Flow strip (what happens behind the scenes)
A horizontal row of 4 small cards joined by violet chevrons (stacked vertically on mobile, chevrons rotated 90°). Each card has a lucide icon, a title and one line.

| # | Icon | Title | Line |
|---|---|---|---|
| 1 | PhoneMissed | You miss the call | On a job, driving, or after hours. |
| 2 | Bot | AI picks up | Friendly, says it's an assistant, gets the job details. |
| 3 | ClipboardList | Job gets logged | Name, number, problem, postal code, how urgent. |
| 4 | MessageSquare | You get a text | About 30 seconds later. Call back and book it. |

CTA under it: `Book a free 15-min call →`.

### 5.6 What you get in the free 21-day pilot

**Header:**
- Eyebrow: `THE PILOT`
- H2: `21 days. Free. We do the setup.`

**Three cards:**

1. **We set it up in your name.** We build your receptionist with your services, your service area and your emergency rules. You keep your number. Setup takes about 48 hours.
2. **It catches every missed call.** For 21 days, every call you miss gets answered, logged and texted to you. Gas-smell calls are told to call 911 and Enbridge first.
3. **We show you what it caught.** At the end, you get a one-page report: calls caught, after-hours calls, and jobs you would have lost. Then you decide.

CTA under the cards: `Start my free pilot →`, linking to `[CALENDLY URL]`.

### 5.7 What are missed calls costing you? (calculator, replaces case studies)

**Header:**
- Eyebrow: `THE MATH`
- H2: `What are missed calls costing you?`

**Layout:** one card. Inputs on the left, result on the right.

**Inputs** (shadcn Slider plus a number field for each):
- Missed calls per week: default 5, range 0–40
- Average job value: default $450, range $100–$3,000, step 50. Note under it: `Typical plumbing service call. HVAC jobs often run higher.`
- How many of those would have booked: default 40%, range 10–80%

**Result:**
- Label: `Estimated work walking to competitors each year`
- Value: `missed × value × rate × 52`, formatted as CAD with no cents, Plus Jakarta Sans 800 at `clamp(44px,6vw,64px)` in violet. Animate the number when it changes over 0.4s.
- Fine print: `Estimate only. Your numbers, not a promise.` 12px at 50%.

CTA under the card: `Catch those calls free for 21 days →`.

### 5.8 Honest proof block (no testimonials)

**Header:**
- Eyebrow: `WHO WE ARE`
- H2: `We're new. That's why the first 5 get the best deal.`

**Left:** two founder photo slots, `[PHOTO RAKUL]` and `[PHOTO ABINAJAN]`. Circles 88px across with a 1px violet ring. If an image is missing, show the initials `R` and `A` on `--night`.

**Right, body text:** `We're Rakul and Abinajan, two engineering students at Toronto Metropolitan University. We built Chasr because good trades lose jobs every day to a phone that rang while their hands were full. We answer our own phones. Text us anytime.`

**Contact line:** `[YOUR PHONE]` · `[YOUR EMAIL]` · Toronto, ON.

**Founding Five tracker (below):**
- Label: `Founding client spots`
- Five chevron icons in a row. Filled violet means taken; a hollow outline means open.
- Driven by `const FOUNDING_TAKEN = 0;`, placed at the top of the file with a comment saying update by hand.
- Text: `{5 - FOUNDING_TAKEN} of 5 spots left`

### 5.9 Pricing (id="pricing")
H2: `Simple pricing.`

Two cards side by side.

**Founding rate (highlighted card):**
- 2px violet border, plus a small top pill: `FIRST 5 CLIENTS`
- Price: `$199` / month, in CAD
- Bullets:
  - Locked in for 12 months
  - $0 setup
  - No contract, cancel anytime
  - 100 answered calls a month included, then $1 per call
  - 21-day free pilot first
- Button: `Claim a founding spot →`

**Standard card:**
- Price: `$249` / month, in CAD
- Bullets:
  - 21-day free pilot first
  - 100 answered calls a month included, then $1 per call
  - Monthly report
  - Local support from people in the GTA
- Secondary button: `Book a free 15-min call`

### 5.10 FAQ
shadcn Accordion, single open, max-width 760px. Six questions, verbatim:

1. **Do I need a new phone number?** No. You keep your number. Calls you don't pick up get forwarded to your Chasr receptionist.
2. **Does it sound like a robot?** Call the demo line and judge for yourself. It also tells callers it's an assistant, because that's the honest thing to do.
3. **What about emergencies?** You set the rules. Burst pipes and no-heat calls get flagged as HOT. Anyone who smells gas is told to leave and call 911 and Enbridge.
4. **What happens after the 21 days?** You get a report of everything it caught. If it's worth it, you continue at your rate. If not, we switch it off. No charge.
5. **Can I cancel?** Yes. Founding clients have no contract. Text us and it's done.
6. **Who's behind this?** Two TMU engineering students based in Toronto. You'll deal with us directly.

### 5.11 Final CTA band
- Full-width panel on `--night-2` with the hero glow repeated, everything centred.
- H2: `Stop losing jobs to voicemail.`
- Sub: `Try the demo line now, or book 15 minutes and we'll set up your free pilot.`
- Buttons: `Call the demo line →` (primary) and `Book a free 15-min call` (secondary).

### 5.12 Footer
- Logo, then `© 2026 Chasr · Toronto, ON`.
- Links: `Privacy` (route `/privacy`, a placeholder page with the heading "Privacy Policy" and the line "Full policy coming soon. Contact [YOUR EMAIL]."), and `Contact` (mailto).
- Disclosure line, 12px at 45%: `Calls handled by Chasr may be answered by an AI assistant and recorded to create a job summary. Text messages go only to the business owner. Estimates on this page are examples, not guarantees.`

### 5.13 Mobile sticky bar
At widths under 768px, show a fixed bottom bar after the hero has scrolled past:
- 64px high, `rgba(5,5,15,0.9)` with blur, safe-area padding.
- Two equal buttons: `Call demo` (primary, `tel:`) and `Book call` (secondary).

## 6. Responsive

| Element | <640px | ≥768px | ≥1024px |
|---|---|---|---|
| H1 | 40px | 56px | 72px |
| Hero | stacked, phone scaled to 85% | stacked | 2 columns |
| Numbers strip | stacked, horizontal dividers | 3 columns | 3 columns |
| Flow strip | vertical | 2×2 | 4 in a row |
| Pricing | stacked, founding card first | 2 columns | 2 columns |

There must be no horizontal scroll at 375px. Use `100dvh` only where needed; the hero does not have to fill the viewport.

## 7. Constraints (read last, follow strictly)

**Do NOT add:**
- testimonials
- client logos
- "Trusted by" bars
- star ratings or review counts
- case studies
- any revenue results or percentages not written above
- stock photos
- a background video
- extra sections
- a hamburger menu
- emoji (except the single 🔧 in the phone mock-up bubble)
- lorem ipsum
- any made-up phone numbers outside the clearly labelled mock-up

**Must:**
- Every CTA goes to either `tel:[DEMO NUMBER]` or `[CALENDLY URL]`.
- The response-time claim stays at "about 30 seconds" everywhere.
- Prices are in CAD.
- All text meets 4.5:1 contrast.
- Lighthouse mobile performance is 85 or higher.

**Acceptance (first viewport, desktop):**
- Near-black page with a soft violet glow at the top left.
- Chevron logo top left, `Call the demo line` button top right.
- Huge white two-line headline on the left with the second half in lavender.
- Two buttons below it.
- On the right, a phone where a missed call turns into a violet job-text bubble while a timer counts to 0:28.
