# Yahoo Mail Onboarding Prototype — CLAUDE.md

## Project Overview

You are a **Director of Product Management at Yahoo**, working on the **Yahoo Mail** product, specifically on the **User Growth squad**. This prototype was built during a **2-day hackathon** to demonstrate a Duolingo-inspired onboarding flow designed to increase **net new DAU (Daily Active Users)**.

The core hypothesis: activation (converting signups to daily active users) is the biggest bottleneck to DAU growth — not acquisition. A gamified, personalized onboarding flow modeled on Duolingo's progressive commitment mechanic can meaningfully move Day 1, Day 7, and Day 30 retention.

---

## Current Goal

Build a **working mobile-optimized web prototype** of a full onboarding flow to demo at the hackathon. The prototype lives as a single React/HTML artifact in Claude and is designed to be opened on a phone browser — no native app or TestFlight required.

---

## The Full Onboarding Flow (10 Screens)

| Screen | ID | Description |
|--------|----|-------------|
| 1 | `s1` | **Hook** — staggered animation-in, feature rows, always-enabled CTA |
| → | transition | Purple transition screen with emoji + fun message + loading dots |
| 2 | `s2` | **Categories** — pick what's in your inbox (6 options), XP on each tap, CTA unlocks at 1+ |
| → | transition | Purple transition |
| 3 | `s3` | **Deep Dive** — dynamic branching questions based on category picks, one card at a time, auto-advances on selection, XP on each answer |
| → | transition | Purple transition |
| 4 | `s4` | **Streak Setup** — pick morning/midday/evening, fake iOS notification modal appears after CTA tap |
| → | transition | Purple transition |
| 5 | `s5` | **Celebration 1** — standalone confetti + level-up moment before BYOI |
| → | transition | Purple transition |
| 6 | `s6` | **BYOI (Bring Your Own Inbox)** — connect Gmail or Outlook, optional framing, skip available |
| 7 | `s7` | **BYOI Celebration** — only shown if user connected an inbox; green celebration screen with connected summary |
| → | transition | Purple transition |
| 8 | `s8` | **Building Screen** — animated checklist of 6 steps ticking off sequentially with progress bar |
| 9 | `s9` | **Fake Inbox** — full app shell with emails personalized to category picks |

---

## Key Product Decisions Made

### Why this flow
- Duolingo's core mechanic: **progressive commitment** — each step asks for a little more, but only after delivering value first
- **BYOI (Bring Your Own Inbox)** is the strategic unlock — it reframes Yahoo Mail as an email *client*, not just an email *provider*, making the TAM anyone with an email address (not just people willing to switch)
- The sorting/personalization flow is "**a settings screen disguised as a game**" — users feel like they're playing, but the output is real inbox configuration
- **Streak mechanic** anchors a daily open habit before users even see their inbox

### Target users
- **New signups** (primary)
- **Lapsed/returning users** (re-onboarding variant discussed but not yet built)
- **Gen Z** and **Gmail/Outlook switchers** are the priority growth segments

### BYOI placement
- BYOI is intentionally placed *after* 3 positive interactions — by that point the user has experienced value, making the connect ask land much more effectively than if it were step 1

### Notification prompt
- Fake iOS-style modal (not a real browser permission request) — safer for demo, more polished, looks native

### Final inbox
- Full app shell: top search bar, tab navigation (Primary / Updates / Deals / Social), email list with unread indicators, compose FAB, bottom nav
- Emails are **personalized to the categories the user picked** during onboarding

---

## Key Technical Decisions

### Stack
- **Single-file HTML/JS** rendered as a Claude artifact (no build step, no dependencies to install)
- **No React Native** — deliberately avoided due to 2-day solo hackathon constraint (environment setup would eat too much time)
- **Mobile-optimized web** — 375px phone frame, touch-friendly tap targets, designed to demo on any phone browser via the Claude.ai URL

### Fonts
- **Inter** via Google Fonts (`https://fonts.googleapis.com/css2?family=Inter:wght@400;500;600;700;800;900`)

### Audio
- **Web Audio API** (no library) — synthesized sounds built inline:
  - `sel` — short ascending tone on selections
  - `ok` — 3-note ascending chord on completions
  - `lvl` — 5-note fanfare on level-up/celebration screens

### Haptics
- **Vibration API** (`navigator.vibrate`) — pattern-based haptic feedback on all interactions

### Animations
- **Pure CSS** — `@keyframes` for all animations (no animation library)
- Key animations: `bIn` (bounce in), `slideIn`, `stagger1` (fade up with delay), `celebrate`, `confF` (confetti drop), `shimmer` (progress bar), `floatUp` (XP float), `notifSlide`, `dotPulse`

### State management
- Plain JS object `S` holds all session state:
```js
S = {
  cats: [],          // selected inbox categories
  deepQs: [],        // dynamically built question list
  deepAnswers: {},   // answers keyed by question index
  currentCard: 0,    // current deep dive card index
  connected: [],     // connected inbox providers
  totalXP: 0         // accumulated XP
}
```

### Deep dive branching logic
- Questions are built dynamically from `deepDefs` object keyed by category
- Each category maps to 1 question with 3–4 options
- Categories selected on screen 2 determine which questions appear on screen 3
- Auto-advances to next card 280ms after selection

### Transition screens
- Injected dynamically as a temporary DOM element with `z-index: 100`, auto-removed after 1400ms
- Purple gradient background (`linear-gradient(135deg, #6D28D9, #7C3AED, #A78BFA)`)

### Confetti
- Dynamically spawned `div` elements with random position, size, color, duration, and delay
- Removed from DOM automatically via animation end

### XP float
- `position: fixed` label spawned at element's `getBoundingClientRect()` position
- Floats upward and fades out over 800ms, then removed from DOM

---

## Design System

### Colors
| Token | Value | Usage |
|-------|-------|-------|
| Primary | `#7C3AED` | Buttons, progress, selected states |
| Primary dark | `#5B21B6` | Button shadow/press |
| Primary light | `#A78BFA` | Gradients, XP bar |
| Background tint | `#F9F7FF` | Cards, unselected states |
| Border | `#EDE9FE` | Card borders |
| Success | `#16A34A` / `#F0FDF4` | Connected states |
| Streak | `#F97316` | Time selection, streak UI |
| Transition bg | `linear-gradient(135deg, #6D28D9, #7C3AED, #A78BFA)` | Between-screen transitions |

### Button behavior
- CTA buttons use `disabled` attribute — disabled state renders at `opacity: 0.35` with gray shadow
- Enabled state has Duolingo-style **3D press effect**: `box-shadow: 0 6px 0 #5B21B6`, collapses to `0 2px` on `:active`
- Shine sweep animation (`btnShine`) runs continuously on enabled buttons

### Progress bar
- Shimmering gradient animates continuously via `shimmer` keyframe
- Width transitions smoothly with `cubic-bezier(.4,0,.2,1)`
- Rotating encouragement messages cycle every 2.2s per screen

---

## Files & Structure

Everything lives in a **single HTML artifact** rendered inside Claude. There is no external codebase. To use this outside of Claude:
1. Copy the full widget code from the artifact
2. Wrap it in a standard HTML boilerplate (`<!DOCTYPE html>`, `<html>`, `<head>`, `<body>`)
3. Remove the `window.storage` and `sendPrompt` references if moving outside Claude
4. Serve as a static HTML file — no server needed

---

## Where We Left Off

The prototype is **functionally complete** as of the end of the hackathon session. All 10 screens are built and working including:
- Full flow from hook → fake inbox
- Dynamic branching deep dive questions
- Purple transition screens between all major steps
- Fake iOS notification modal on streak screen
- Standalone celebration screens (post-sort and post-BYOI)
- Animated building screen
- Personalized fake inbox shell

### Known gaps / next iterations discussed
- **Re-onboarding variant for lapsed users** — same flow, different copy ("a lot has changed since you've been gone"), skip personalization, lead with what's new — not yet built
- **Draggable swipe cards** — an earlier version had tap-to-dismiss AI win cards; the final version removed this screen; could be reintroduced post-hackathon
- **Real BYOI OAuth** — prototype simulates the connect; production would need Gmail API / Microsoft OAuth integration
- **Real notification permissions** — currently a fake modal; production would call the browser Notifications API
- **Actual streak backend** — no persistence; all state resets on refresh

### Recommended next steps post-hackathon
1. Present the prototype to stakeholders — open on mobile and walk through all 10 screens live
2. Write the **pitch narrative**: problem → insight → demo → Q2 ask
3. If greenlit, scope a **real engineering estimate** for the onboarding flow
4. Run a **usability study** with 5 users on the prototype before writing the PRD
5. Define **success metrics**: onboarding completion rate, BYOI connect rate, Day 7 retention, notification opt-in rate

---

## Context: Broader Growth Strategy

This prototype supports a larger Q2 user growth initiative focused on **net new DAU**. Key strategic threads discussed in this session:

- **BYOI is the TAM unlock** — positions Yahoo Mail as a client, not just a provider
- **Activation over acquisition** — marketing owns top-of-funnel signups; product owns converting them to DAU
- **Gen Z and Gmail/Outlook switchers** are the priority segments
- Other growth ideas explored (not prototyped): AI inbox showcase during onboarding, referral mechanic for BYOI users, Yahoo Sports/Finance as entry points for Gen Z, Gmail migration wizard, switcher-targeted landing pages