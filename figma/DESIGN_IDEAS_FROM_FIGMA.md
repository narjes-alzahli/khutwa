# Design Ideas from Figma (Khatwa Web Version)

Extracted from `figma/Untitled.make` → `ai_chat.json` (Figma Make assistant). Use these as reference when building the Flutter app.

---

## 1. App-wide background

- **Idea:** A subtle **desert sand texture** (or similar) as a full-screen background across the app.
- **Implementation:** Fixed background image with a **semi-transparent overlay** so content stays readable; “depth without distraction.”
- **Applied to:** Onboarding, auth screens, and all main app screens (Home, Tracking, Stats, Community, Profile).
- **Note:** Avoid heavy gradients; the Figma version removed gradient backgrounds in favor of this single background image.

---

## 2. Community screen: two sections

- **Timeline (Strava-style feed)**  
  - Social feed of completed walks.  
  - Each post: distance, duration, steps, calories.  
  - **Like** (e.g. heart) and **comment** on posts.  
  - Comments can expand/collapse; add new comments in the UI.  
- **Walking Circles**  
  - Group discovery and management (join/create circles).  
- Keep both sections on the same Community tab (e.g. Timeline first, then Walking Circles).

---

## 3. Visual style

- **Glass-morphism** for some surfaces (e.g. cards, nav) to keep the “premium” feel.  
  (We reverted glass on primary buttons; consider glass only for cards/secondary surfaces.)
- **Smooth animations** on transitions and interactions.
- **Cairo** font, **RTL**, **Desert Sand / Emerald / Pearl White / Rose Gold** palette (already in `app_theme.dart`).

---

## 4. Summary

| Idea                    | Where to use in Flutter                    |
|-------------------------|--------------------------------------------|
| Subtle background image | All scaffolds (or a shared `AppLayout`)    |
| Timeline + Circles      | `CommunityScreen` (two sections)           |
| Post stats + like/comment | Community feed items                     |
| Glass-morphism          | Cards / secondary surfaces (optional)     |

These are design directions only; implement step by step in the existing Flutter structure.
