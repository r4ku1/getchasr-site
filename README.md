# getchasr-site

The Chasr landing page: missed-call AI receptionist for GTA plumbers & HVAC.
Live at **https://getchasr.ca** (Netlify project `getchasr`).

## What's here
| Path | What it is |
|---|---|
| `index.html` | The whole website (one file: HTML, CSS, JS) |
| `og.png` | Link-preview image (1200×630) |
| `brand/chasr-logo-animated.svg` | Animated chevron logo |
| `video/` | Launch videos (no-voice + voice cut), voiceover script, `add-voice.sh` |
| `docs/` | The build prompt and fix prompt the site was made from |

## Editing the site
Settings live at the top of the `<script>` in `index.html`:
`DEMO_NUMBER`, `CALENDLY_URL`, `CONTACT_EMAIL`, `TEXT_NUMBER`, `FOUNDING_TAKEN` (update by hand as founding clients sign), photo and demo-audio URLs.

Edit on GitHub (pencil icon) → Commit → Netlify redeploys automatically.
Each deploy uses Netlify free-plan credits, so batch small changes into one commit.

## Personalised links
`https://getchasr.ca/?b=Mario's%20Plumbing&n=Mario&a=Brampton&src=call`
