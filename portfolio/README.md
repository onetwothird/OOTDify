# Penggi — AI Fashion Assistant

![Penggi cover](public/cover.png)

**Category:** Mobile App · AI Fashion · 2026
**Platform:** Android (Expo / React Native) + Flask AI backend + Supabase

Penggi (repo: OOTDify) is an Android-first AI fashion assistant. Snap your
clothes and Penggi cuts each piece out of its background, tags it, and files it
into a private digital closet. From there you build outfits, plan what to wear
on a calendar, try looks on with AI, and share them with a community — guided
by **Penggi**, a penguin mascot who also works as a chat stylist in English,
Filipino, or Taglish.

> **Privacy-first by design.** Wardrobe and body photos live in private,
> per-user storage buckets and are only shown back through short-lived signed
> URLs. Every user-owned table is scoped by Row-Level Security to `auth.uid()`,
> and the backend derives identity from the validated session token — never
> from a client-supplied id. No fake data: every screen renders real rows and
> failures are surfaced honestly.

---

## Screenshots

All screens are from the real app running on an Android emulator, signed in to a live account.

| | | |
|---|---|---|
| <img src="public/features/01-welcome.png" width="240" alt="Welcome"> | <img src="public/features/02-sign-up.png" width="240" alt="Sign up"> | <img src="public/features/03-log-in.png" width="240" alt="Log in"> |
| **Welcome** | **Sign up** | **Log in** |
| <img src="public/features/04-onboarding.png" width="240" alt="Onboarding"> | <img src="public/features/05-home.png" width="240" alt="Home"> | <img src="public/features/06-home-dark-mode.png" width="240" alt="Home — dark mode"> |
| **Onboarding** | **Home** | **Home — dark mode** |
| <img src="public/features/07-wardrobe-closet.png" width="240" alt="Wardrobe"> | <img src="public/features/08-item-detail.png" width="240" alt="Item detail"> | <img src="public/features/09-add-to-closet.png" width="240" alt="Add to closet"> |
| **Wardrobe** | **Item detail** | **Add to closet** |
| <img src="public/features/10-outfits.png" width="240" alt="Outfits"> | <img src="public/features/11-outfit-builder.png" width="240" alt="Outfit builder"> | <img src="public/features/12-ai-outfit-picker.png" width="240" alt="AI Outfit Picker"> |
| **Outfits** | **Outfit builder** | **AI Outfit Picker** |
| <img src="public/features/13-outfit-calendar.png" width="240" alt="Outfit calendar"> | <img src="public/features/14-photo-try-on.png" width="240" alt="Photo try-on"> | <img src="public/features/15-ask-penggi.png" width="240" alt="Ask Penggi"> |
| **Outfit calendar** | **Photo try-on** | **Ask Penggi** |
| <img src="public/features/16-discover-looks.png" width="240" alt="Discover"> | <img src="public/features/17-discover-comments.png" width="240" alt="Look & comments"> | <img src="public/features/18-community-feed.png" width="240" alt="Community feed"> |
| **Discover** | **Look & comments** | **Community feed** |
| <img src="public/features/19-community-chats.png" width="240" alt="Chats"> | <img src="public/features/20-group-chat.png" width="240" alt="Group chat"> | <img src="public/features/21-chat-message-actions.png" width="240" alt="Message actions"> |
| **Chats** | **Group chat** | **Message actions** |
| <img src="public/features/22-profile.png" width="240" alt="Profile"> | <img src="public/features/23-notifications.png" width="240" alt="Notifications"> | <img src="public/features/24-settings.png" width="240" alt="Settings"> |
| **Profile** | **Notifications** | **Settings** |

---

## Features

### Onboarding & account
- Email sign-up / login / password reset, plus Google and Facebook sign-in
- Onboarding and consent flow; permission prompts wait until after Penggi's welcome
- Profile with avatar, cover photo, name, and favorite styles, colors, sizes and occasions
- Biometric app lock (fingerprint / face)

### Home
- Penggi speech bubble whose lines are generated from your real state (wardrobe, plans, friends)
- Tap Penggi to open the AI stylist chat
- Friends' recent looks

### Wardrobe (closet + outfits)
- Add clothes by camera or gallery, multi-upload with per-image success/failure reporting
- Automatic garment cut-out (background isolation on the backend)
- AI garment vision auto-tags category, color, brand, style, season and occasion
- Search, filter, favorite, edit and delete
- Manual outfit builder with compatibility scoring
- Outfit planner calendar — assign looks to dates
- Saved looks and item detail pages

### AI styling
- **Ask Penggi** — chat stylist powered by Gemini 2.5 Flash with rate-limit fallback; Penggi changes pose while greeting, thinking and explaining
- **AI Outfit Picker** — pick an occasion and weather; the server composes complete looks from the real catalog
- Recommendations and complete-the-look suggestions

### Virtual try-on
- **Photo try-on** — dress a preset model (Ava, Leo, Mia, Kai, Rin, Sam) or your own face / full-body photo in a saved outfit using a Gemini image model, then save the result to the outfit (daily limit enforced server-side)
- **Live AR try-on** — on-device pose tracking (VisionCamera + TFLite + Skia) overlays a full five-piece outfit including accessories; a "Go realistic" mode streams to Decart over LiveKit/WebRTC

### Discover
- Ranked feed of shared looks and pieces
- Look sheets, piece views and threaded comments with replies

### Community
- Feed posts with comments and replies, friends, directory and friend profiles
- **My Day** posts
- **Chat** — category rooms and direct messages with reply, emoji reactions, edit window, *unsend for everyone* / *remove for me*, and media
- Chat settings (appearance, mute, members) and live presence

### Notifications
- In-app inbox with bell, native push (Firebase Cloud Messaging), deep links to the relevant screen

### Settings
- Language: English / Filipino · Theme: light / dark / system
- Notifications and vibration
- Accessibility: text size, bold text, high contrast, reduce motion
- Backup, Help (illustrated how-to guide), About, Privacy Policy, Terms, data export and account deletion

---

## Tech Stack

| Layer | Technology |
|---|---|
| Mobile | Expo SDK 58, React Native 0.88 (New Architecture), React 19, TypeScript, Expo Router |
| State & storage | Zustand, expo-sqlite, AsyncStorage |
| UI & motion | Reanimated 4, Worklets, Gesture Handler, Keyboard Controller, expo-image |
| Live AR | VisionCamera 5 (+ resizer & worklets), react-native-fast-tflite, React Native Skia |
| Realtime video | LiveKit, WebRTC, Decart SDK |
| Backend | Python 3.12, Flask 3, gunicorn, Docker, Railway |
| Computer vision | Ultralytics YOLO (detection, pose, segmentation), OpenCV, ONNX Runtime |
| Generative AI | Google Gemini (stylist chat, garment vision, image try-on), Anthropic Claude (garment description) |
| Data & auth | Supabase — Auth, Postgres with RLS, private Storage buckets, SQL migrations |
| Media & push | Cloudinary (avatars), Firebase Cloud Messaging |
| i18n | English + Filipino translations |
| Quality | Jest, pytest, ESLint, strict TypeScript, conventional commits |

## Architecture

```
┌──────────────┐   HTTPS    ┌──────────────────────┐
│  Expo app    │──────────▶ │  Flask API (Railway) │──▶ Gemini · Claude · YOLO · ONNX
│  (Android)   │            └──────────┬───────────┘
│              │                       │ service-role (backend only)
│              │──────────▶ ┌──────────▼───────────┐
│              │            │ Supabase             │
│              │            │ Auth · Postgres+RLS  │
│              │            │ private Storage      │
│              │──────────▶ └──────────────────────┘
│              │──────────▶ LiveKit / Decart (realistic live try-on)
└──────────────┘
```

The app is feature-first: `src/features/<feature>/` owns its types, services,
hooks and components, while `src/app/` holds Expo Router routes only. Only
`EXPO_PUBLIC_*` variables reach the bundle; secrets such as the Supabase
service-role key live exclusively on the backend.

## My role

Designed and built end to end — product and UI, the Expo app, the Flask AI backend, the Supabase schema and RLS
policies, and the Android native build pipeline.
