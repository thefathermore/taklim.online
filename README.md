# Tiny Streak

An Android-first Flutter app that turns any YouTube playlist or video list into a calm daily learning habit of **at most 15 minutes** plus a **2-question quiz**, protected by a lifetime streak (5 lesson days + 1 weekly synthesis quiz + 1 rest day per week) — with optional **PDF ebook / serialized Google Drive PDF matching**, an **embedded PDF reader**, and **WYSIWYG + freehand notes**.

---

## Features

- **Deterministic Streak Engine**: Pure-Dart, clock-injectable schedule & streak calculator (`lib/features/streak/`) supporting versioned settings (effective tomorrow), pause/resume without burning, holidays, weekly synthesis quizzes, and multi-day absences.
- **YouTube + Gemini AI Ingestion**: Plain REST integration with Gemini (`gemini-3.8-flash`) splitting videos into ≤15-minute topic chunks, 3–6 key points, and 2 standalone MCQs — with 45-min windowing for >90-min videos, captions fallback, manual transcript paste fallback, and free-tier quota (`28,800 s/day` + `429 Retry-After`) awareness.
- **3-Mode Playback**:
  1. **Listen** (background audio with screen off, lock-screen controls, `ClippingAudioSource`, 0.75x–2.0x speed, headphone-unplug & audio-focus pause).
  2. **Watch** (official YouTube IFrame Player with wakelock, auto-pause on background, strict video-time completion).
  3. **Open in YouTube** (last-resort fallback with timestamp deep-link and `"I finished"` unlock).
- **PDF Ebook & Serialized Google Drive PDFs**:
  - Import **1 PDF ebook** per program (local file picker or public Google Drive file link).
  - Import **serialized PDFs** from a public Google Drive folder or multiple Drive file links (no login, cached locally).
  - Hybrid matching: deterministic filename/number/title matching first, Gemini text-only matching for ambiguous files and ebook `[startPage, endPage]` ranges, plus manual override.
  - **Embedded PDF Reader & Notes**: Persistent compact audio bar + `Player | PDF | Notes` tabs, auto-jump to matched page, **Split View** draggable Notes sheet over the PDF, **WYSIWYG** rich-text notes (`flutter_quill`), and **Freehand** ink canvas (`perfect_freehand`).
- **Exact 14-Day Notifications**: Rolling window-start & `windowEnd - lead` reminders (cancelled immediately on completion, silent on holidays, boot/timezone/time receivers, OEM battery guide).
- **Offline Demo Mode & Time Travel**: Tucked in **Settings → Demo & Debug** so you can test the entire 7-day ritual offline without an API key.

---

## Prerequisites & Local Setup

1. Install **Flutter stable** (3.50.1+ / Dart 3.14+) and Android Studio / Android SDK.
2. Fetch dependencies & run Drift codegen:
   ```bash
   flutter pub get
   dart run build_runner build
   ```
3. Run static analysis & all unit/widget/integration tests:
   ```bash
   flutter analyze
   flutter test
   ```
4. Run on a connected Android device or emulator:
   ```bash
   flutter run
   ```

---

## How to Get a Free Gemini API Key

1. Open [Google AI Studio](https://aistudio.google.com/apikey) and sign in with your Google account.
2. Click **Create API key** (select or create a Google Cloud project).
3. Copy the key, open **Tiny Streak → Settings → Gemini API Key**, paste it, and tap **Save & Test Key**.
4. The key is stored locally in Android encrypted secure storage (`flutter_secure_storage`) and never committed to code.

---

## Assumptions

- **Working Name & Model Constants**: Display name (`Tiny Streak`) and Gemini model (`gemini-3.8-flash`) are each kept in one place (`lib/core/constants.dart`).
- **3 Playback Modes**: All three playback modes (**Listen**, **Watch** via official YouTube IFrame Player + `"Watch instead"` toggle, and **Open in YouTube**) are included; the "out of scope: video playback" note is scoped to excluding custom native MP4 players and offline video downloads.
- **Weekly Quiz on Partial / Missed Weeks**: Weekly Quiz runs whenever ≥1 lesson chunk was scheduled since the previous quiz or program start (covering all scheduled chunks from that week, even missed ones). If 0 chunks were scheduled, the quiz day is treated as a rest day.
- **Daily Window Boundaries**: Strict cutoff at `windowEnd` for both audio/video completion and quiz submission; same-day window (`windowStart < windowEnd`, minimum 30 minutes) evaluated in device local wall-clock time.
- **AI Ingestion 3-Tier Fallback**: Direct YouTube URL via Gemini REST → YouTube captions (`youtube_explode_dart`) → `needsManualTranscript` UI sheet for pasting a transcript manually (or skipping).
- **PDF Import & Matching (No Login)**: Google Drive imports work with public `"Anyone with the link"` files/folders without OAuth, cached locally under app documents. Serialized PDFs use deterministic matching first and Gemini text fallback when ambiguous; single ebooks match page ranges via extracted outline/headings.
- **Demo Mode & End of Program**: Demo Mode lives in **Settings → Demo & Debug**. Completed programs show a celebratory state preserving the streak with options to add videos or switch programs.
- **Notes & PDFs**: Optional study aids that never block streak completion, remain hidden during quizzes for honest recall, and are viewable/editable anytime in **Progress → Library**.

---

## YouTube Terms of Service Notice

> **Important**: **Listen mode** resolves audio-only streams using `youtube_explode_dart`, which relies on unofficial extraction that may break at any time if YouTube changes its player or signatures, and may violate YouTube's Terms of Service. **This build is strictly for personal, non-commercial use.** **Watch mode** uses the official embedded YouTube IFrame Player API.

---

## Building a Release APK

```bash
flutter build apk --release
```

The release APK will be output to:
`build/app/outputs/flutter-apk/app-release.apk`
