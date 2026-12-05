# Repository Audit Report: `Scholarship_hive`

**Audit Date:** 2026-12-05  
**Target Repository:** `https://github.com/hammadbh39-hub/Scholarship_hive.git` (`c:\Users\UC\StudioProjects\scholarship_hive`)  
**Audited Commit:** `317457acabdc845ceb6b546264764e0a71d0ca24` (`main`)  
**Audit Scope:** Strictly read-only static inspection of Git history, tracked files, unlinked nested submodules, dependencies, architecture, security posture, licensing, originality, and GitHub repository metadata. No application code was executed and no existing repository files were modified.

---

## 1. Executive Summary

`Scholarship_hive` is a **Flutter multi-platform mobile/desktop/web application** built for **ScholarshipHive Edutancy** (a Pakistan-based international education and study-abroad consultancy led by CEO Abdul Wahab, with offices listed in Lahore, Islamabad, and Minchinabad). The repository combines:

1. A large **informational and marketing frontend** (home screen, 16 country/scholarship study guides, IELTS/visa/FAQ/team/contact/privacy screens) mirroring content and media from the consultancy's WordPress site (`scholarshiphiveedutancy.com` / `scholarshiphive.com`).
2. **Firebase Authentication & Google Sign-In** connected to a **local-only Student Portal** (`SharedPreferences`-backed).
3. A **Processing Management System (PMS) client** (`lib/pms/`) integrating via REST API, PHP HTML-form/CSV fallback, FCM push notifications, native biometrics, and an embedded `WebView` with a hosted Railway backend (`https://scholarshiphivepms.up.railway.app`).
4. **AI Chatbot and Voice Calling Agent integrations** pointing to Railway-hosted services (`https://web-production-02b1d.up.railway.app` and `https://callingagent-production-ef22.up.railway.app/`), whose source repositories exist locally under `ai_services/` as **unconfigured Gitlinks without a `.gitmodules` file**.

### Key Audit Verdicts

| Assessment Dimension | Verdict | Confidence | Summary |
| :--- | :--- | :--- | :--- |
| **Project Authenticity & Originality** | **Custom / Brand-Authentic (Heavily AI-Assisted & Internally Duplicated)** | High | Built specifically for ScholarshipHive Edutancy; no third-party commercial app reskin detected. However, **44.6%** of eligible non-blank lines are cross-file duplicated boilerplate across `lib/`, and `ai_services/` contains two separate projects authored by `moazzamgml6-cmyk`. |
| **Git History & Commit Authenticity** | **Single Squashed / Initial Commit** | Verified | Only **1 commit** exists in `main` (`317457acabdc845ceb6b546264764e0a71d0ca24`), unsigned, committing 279 entries (87,847 insertions) at once. |
| **Security Posture** | **High Risk** | Verified | Hardcoded default login credentials with one-tap demo chips in `PmsLoginScreen`, client-side role/credential hints in `PmsService`, hardcoded Vapi key/assistant ID in orphaned `CallingAgentButton`, hardcoded local machine SQLite path & default password in `scripts/provision_students.py`, and debug signing configured for Android `release` builds. |
| **Code Quality & Maintainability** | **Poor (Marketing Screens) / Moderate (PMS Module)** | Verified | 16 massive screen files (1,945–4,631 raw lines each) with duplicated drawers/footers/backgrounds, 4 dead/orphaned Dart files, 1,044 deprecated `.withOpacity()` calls, and a stale default `test/widget_test.dart`. `lib/pms/` is comparatively modular. |
| **Build & Deployment Readiness** | **Not Production-Ready** | Verified | Missing `.gitmodules` breaks clean clones of `ai_services/`; Android release uses debug signing; `pubspec.yaml` depends on `sdk: ^3.13.4` and `compileSdk = 37` / `ndkVersion = "30.0.16248370"`; Gradle problem reports and `.bak` files are committed. |
| **Repository Visibility** | **Currently Public** (History Unverifiable) | Verified / Partial | Verified `public` via GitHub API on 2026-12-05. Prior visibility transitions (if any) cannot be verified without owner/enterprise audit logs. |

---

## 2. Project Purpose, Architecture & Tech Stack

### 2.1 Project Purpose
- **Primary Purpose:** Mobile companion and student/staff portal for **ScholarshipHive Edutancy** (`scholarshiphive.com` / `scholarshiphiveedutancy.com`), providing prospective students with country study guides, visa/IELTS information, direct WhatsApp/phone/maps lead channels, AI chat/voice assistance, and an authenticated PMS workflow for admins, backend/frontend processing officers, and students.

### 2.2 Tech Stack

| Layer | Technologies & Versions Observed | Evidence |
| :--- | :--- | :--- |
| **Mobile / Client Framework** | Flutter (`.metadata` revision `6a19cca56475dbfba1478ee68d7bd0c2ef891da1`, Dart SDK `^3.13.4`) | [pubspec.yaml](file:///c:/Users/UC/StudioProjects/scholarship_hive/pubspec.yaml), [.metadata](file:///c:/Users/UC/StudioProjects/scholarship_hive/.metadata) |
| **Auth & Cloud Messaging** | `firebase_core` (`4.15.0`), `firebase_auth` (`6.7.0`), `google_sign_in` (`7.2.0`), `firebase_messaging` (`16.7.0`), `flutter_local_notifications` (`18.0.1`) | [pubspec.lock](file:///c:/Users/UC/StudioProjects/scholarship_hive/pubspec.lock), [firebase_options.dart](file:///c:/Users/UC/StudioProjects/scholarship_hive/lib/firebase_options.dart) |
| **Networking, Storage & Device** | `http` (`1.6.0`), `webview_flutter` (`4.14.1`), `shared_preferences` (`2.5.6`), `local_auth` (`2.3.0`), `file_picker` (`8.3.7`), `path_provider` (`2.1.6`), `permission_handler` (`11.4.0`), `url_launcher` (`6.3.3`) | [pubspec.lock](file:///c:/Users/UC/StudioProjects/scholarship_hive/pubspec.lock) |
| **Voice AI SDK** | `vapi` (`0.1.0`) | [pubspec.yaml](file:///c:/Users/UC/StudioProjects/scholarship_hive/pubspec.yaml), [main.dart](file:///c:/Users/UC/StudioProjects/scholarship_hive/lib/main.dart) |
| **Android Build Toolchain** | Gradle `9.5.0`, AGP `9.1.1`, Kotlin `2.4.0`, Google Services `4.4.4`, `compileSdk = 37`, `JavaVersion.VERSION_17` | [settings.gradle.kts](file:///c:/Users/UC/StudioProjects/scholarship_hive/android/settings.gradle.kts), [build.gradle.kts](file:///c:/Users/UC/StudioProjects/scholarship_hive/android/app/build.gradle.kts), [gradle-wrapper.properties](file:///c:/Users/UC/StudioProjects/scholarship_hive/android/gradle/wrapper/gradle-wrapper.properties) |
| **External PMS Backend** | PHP web application + REST JSON endpoints hosted at `https://scholarshiphivepms.up.railway.app` (`/api/auth/login`, `/admin/login.php`, `/admin/export.php`, etc.) | [pms_service.dart](file:///c:/Users/UC/StudioProjects/scholarship_hive/lib/pms/services/pms_service.dart), [pms_portal_screen.dart](file:///c:/Users/UC/StudioProjects/scholarship_hive/lib/pms/pms_portal_screen.dart) |
| **Provisioning Utility** | Python 3 + `sqlite3` + `bcrypt` (`scripts/provision_students.py`, `test/test_student_portal_and_provisioning.py`) | [provision_students.py](file:///c:/Users/UC/StudioProjects/scholarship_hive/scripts/provision_students.py) |
| **Unlinked AI Submodules (`ai_services/`)** | 1) **Calling_Agent-main**: Next.js `16.2.11`, React `19.2.4`, TypeScript `^5`, Tailwind CSS `^4`, `@vapi-ai/web`, Supabase SSR/JS, Radix/shadcn UI<br>2) **chat_bot-main**: Python FastAPI (`0.139.2`), ChromaDB (`1.5.9`), `google-genai` (`2.14.0`), `langchain-text-splitters`, Groq/xAI OpenAI-compatible client | `ai_services/Calling_Agent-main/frontend/package.json`, `ai_services/chat_bot-main/requirements.txt`, `ai_services/chat_bot-main/app/config.py` |

---

## 3. Repository Inventory & LOC Metrics

All metrics below are derived from the **279 Git-tracked entries** (`git ls-files`) on `main`, with the two unconfigured nested Gitlinks (`ai_services/`) and local `.gitignore`-excluded artifacts reported separately so no third-party/unlinked code inflates the main project totals.

### 3.1 Summary Metrics Table (Main Repository)

| Metric Category | File Count | Raw Lines (Physical) | Non-Blank Lines | Code Lines (Excl. Comments & Blanks) | Notes |
| :--- | ---: | ---: | ---: | ---: | :--- |
| **Total Tracked Entries (`git ls-files`)** | **279** | **87,845** | **80,688** | **77,889** | Includes 164 text files, 113 binary image/icon files, and 2 gitlinks (`160000`). |
| **Binary Assets (Excluded from LOC)** | 113 | 0 | 0 | 0 | 76 `.png`, 19 `.jpeg`, 17 `.jpg`, 1 `.ico` (`assets/images/`, platform icons). |
| **Unlinked Nested Gitlinks (Excluded)** | 2 | — | — | — | `ai_services/Calling_Agent-main`, `ai_services/chat_bot-main` (detailed in §3.4). |
| **Excluded Text Files (Non-Eligible)** | 101 | 6,720 | 6,162 | 5,890 | Generated (`firebase_options.dart`), `pubspec.lock`, Gradle HTML report, `.bak` backups, Flutter platform scaffolds, default `test/widget_test.dart`. |
| **Eligible Authored Source Files** | **63** | **81,125** | **74,526** | **71,999** | 60 Dart files (`57` in `lib/`, `3` in `test/`), 2 Python files, 1 Kotlin file. |
| **Cross-File Duplicated Boilerplate in Eligible Dart** | *(within 60 Dart)* | — | 33,240 | — | 8-line non-blank blocks appearing verbatim in $\ge 2$ eligible Dart files (**44.6%** of eligible non-blank LOC). |
| **Verified Original (Non-Duplicated Eligible LOC)** | **63** | — | **41,286** | — | Eligible non-blank LOC minus cross-file duplicated 8-line blocks (`74,526 - 33,240`). Note: still includes within-file repetition & static marketing copy. |

> **Arithmetic Reconciliation:**  
> - Files: `63 (eligible text) + 101 (excluded text) + 113 (binary) + 2 (gitlinks) = 279 total tracked entries`.  
> - Raw LOC: `81,125 (eligible) + 6,720 (excluded) = 87,845 raw lines`.  
> - Non-Blank LOC: `74,526 (eligible) + 6,162 (excluded) = 80,688 non-blank lines`.

### 3.2 Language-Wise Breakdown of Eligible Authored Source Files

| Language | Eligible Files | Raw LOC | Non-Blank LOC | Code LOC (Excl. Comments) | Share of Eligible Raw LOC |
| :--- | ---: | ---: | ---: | ---: | ---: |
| **Dart** (`lib/` excl. `firebase_options.dart`, `test/` excl. `widget_test.dart`) | 60 | 80,824 | 74,275 | 71,787 | 99.63% |
| **Python** (`scripts/provision_students.py`, `test/test_student_portal_and_provisioning.py`) | 2 | 296 | 248 | 209 | 0.36% |
| **Kotlin** (`android/.../MainActivity.kt`) | 1 | 5 | 3 | 3 | 0.01% |
| **Java / JS / TS / PHP / C++ / Swift** (Eligible) | 0 | 0 | 0 | 0 | 0.00% |
| **Total Eligible Authored Source** | **63** | **81,125** | **74,526** | **71,999** | **100.00%** |

*Note on Excluded Platform Languages:* The 101 excluded text files include Flutter-generated/scaffold files in C++ (`471` raw), C (`195` raw), C/C++ headers (`222` raw), Swift (`104` raw), Gradle Kotlin DSL (`108` raw), XML/Storyboard/XIB (`531` raw), Xcode `project.pbxproj` (`1,376` raw), `pubspec.lock` (`954` raw), HTML (`705` raw, including Gradle's `problems-report.html`), JSON/YAML/config, and `test/widget_test.dart` (`30` raw). No localization (`.arb`/`.l10n`) files exist in the repository.

### 3.3 Dart Functional Module Breakdown

| Module | Files | Raw LOC | Non-Blank LOC | Code LOC | Cross-File Duplication Observation |
| :--- | ---: | ---: | ---: | ---: | :--- |
| **Country & Scholarship Guides** (`lib/study_*.dart`, `lib/scholarships_in_italy_screen.dart`) | 16 | 47,662 | 44,206 | 42,813 | Up to **90.1%** (`study_china_screen.dart`) and **83.3%** (`study_in_sweden_screen.dart`) shared across files. |
| **Marketing, Auth & Admin Screens** (`home`, `about_us`, `contact`, `faq`, `team`, `privacy_policy`, `ielts`, `study_visa`, `services`, `scholarship_applications`, `login`, `signup`, `admin`) | 13 | 20,165 | 18,078 | 17,356 | Heavy duplication in footer/office/contact blocks; `admin_screen.dart` is standalone local-only (`0%` cross-file dup). |
| **PMS Module** (`lib/pms/**`) | 19 | 8,114 | 7,584 | 7,381 | Low cross-file duplication (`0%–27%`); genuine client architecture. |
| **App Shell & Controllers** (`main.dart`, `app_drawer.dart`, `theme_controller.dart`, `floating_buttons_controller.dart`, `neon_background.dart`) | 5 | 2,139 | 1,888 | 1,762 | `neon_background.dart` is unreferenced; `main.dart` embeds inline `GlobalCallingButton`, `GlobalChatbot`, and `SplashScreen`. |
| **Student Portal** (`lib/student_portal/student_portal_screen.dart`) | 1 | 1,425 | 1,360 | 1,336 | Local-only admission & visa tracker (`SharedPreferences`). |
| **AI / Shared Widgets & Services** (`lib/widgets/*`, `lib/services/chatbot_services.dart`, `lib/chatbot_screen.dart`) | 4 | 1,008 | 880 | 861 | 3 of 4 files (`chatbot_screen.dart`, `calling_agent_button.dart`, `chatbot_floating_button.dart`) are unreferenced dead code. |
| **Tests** (`test/*.dart`) | 4 | 341 | 303 | 292 | Includes 3 PMS model/config unit tests (`311` raw) + 1 excluded stale starter `test/widget_test.dart` (`30` raw). |
| **Generated Firebase Config** (`lib/firebase_options.dart`) | 1 | 88 | 82 | 70 | Excluded; generated by FlutterFire CLI. |

### 3.4 Nested Unlinked Gitlinks (`ai_services/`) — Reported Separately

The root repository tracks two directories as raw Gitlink entries (`160000`) without a `.gitmodules` manifest:

| Local Path | Tracked Gitlink Commit | Remote Origin | Author (`git log`) | Files (Text / Bin) | Source LOC (Excl. `package-lock.json` & `documents/*.txt`) |
| :--- | :--- | :--- | :--- | ---: | :--- |
| `ai_services/Calling_Agent-main` | `68fa7f3d0a00f14aeaf8665d696b2ae07e03022a` | `https://github.com/moazzamgml6-cmyk/Calling_Agent-main.git` | `moazzamgml6-cmyk <moazzamgml6@gmail.com>` (2026-10-05) | 61 (59 / 2) | **TypeScript/TSX:** 2,792 raw (2,466 nb)<br>**CSS:** 226 raw<br>**HTML/Config/Docs:** 508 raw<br>*(Excluded `package-lock.json`: 7,440 raw)* |
| `ai_services/chat_bot-main` | `6a0936c12f0b72d064739b3d1269b3f23f70a24a` | `https://github.com/moazzamgml6-cmyk/chat_bot-main.git` | `moazzamgml6-cmyk <moazzamgml6@gmail.com>` (2026-10-05) | 50 (50 / 0) | **Python:** 1,864 raw (1,417 nb)<br>**Config/Docs:** 143 raw<br>*(Excluded `documents/*.txt`: 7,019 raw)* |

*Note:* Both remote URLs under `moazzamgml6-cmyk` return HTTP `404 Not Found` via unauthenticated GitHub API requests (indicating they are private or deleted).

---

## 4. Actual Implemented Features vs. Placeholder / Partial Features

### 4.1 Implemented & Wired Features (Verified by Static Inspection)
- **Navigation & Theme System:** `SplashScreen` → `HomeScreen` ([main.dart](file:///c:/Users/UC/StudioProjects/scholarship_hive/lib/main.dart), [home_screen.dart](file:///c:/Users/UC/StudioProjects/scholarship_hive/lib/home_screen.dart)) with `AppDrawer` ([app_drawer.dart](file:///c:/Users/UC/StudioProjects/scholarship_hive/lib/app_drawer.dart)) and dual light/dark theme toggle (`ThemeController` + `HomeScreen.themeMode`).
- **Country & Informational Screens (24+ screens):** Dedicated guides for Sweden, Turkey, France, South Korea, Estonia, Czech Republic, Finland, Italy (study & scholarships), UK, Austria, China, Germany, Lithuania, Canada, plus Study Visa, IELTS Training, FAQ, Team, About Us, Contact, Services, and Privacy Policy. Content is hardcoded in Dart widgets with WhatsApp/tel/Google Maps `url_launcher` actions and WordPress-hosted images (`scholarshiphiveedutancy.com/wp-content/...`).
- **Firebase Authentication (`LoginScreen`, `SignupScreen`):** Email/password sign-in, password reset email (`FirebaseAuth.instance.sendPasswordResetEmail`), account creation, and Google Sign-In v7 (`GoogleSignIn.instance.initialize()` / `authenticate()`) in [login_screen.dart](file:///c:/Users/UC/StudioProjects/scholarship_hive/lib/login_screen.dart) and [signup_screen.dart](file:///c:/Users/UC/StudioProjects/scholarship_hive/lib/signup_screen.dart).
- **Local Student Portal (`StudentPortalScreen`):** 5-section admission and visa filing tracker backed exclusively by `SharedPreferences` (`PortalStore` in [student_portal_screen.dart](file:///c:/Users/UC/StudioProjects/scholarship_hive/lib/student_portal/student_portal_screen.dart)). Docstring explicitly notes it is *"intentionally local-only"* and *"does not sync with a backend"*.
- **PMS Client (`lib/pms/`):**
  - `PmsService` ([pms_service.dart](file:///c:/Users/UC/StudioProjects/scholarship_hive/lib/pms/services/pms_service.dart)): Singleton `ChangeNotifier` with 45-second polling timer, dual-mode login (REST `POST /api/auth/login` with fallback to PHP form login + CSRF scraping on `/admin/login.php`, `/officer/login.php`, `/student/login.php`), live CSV export parsing fallback (`/admin/export.php`), student CRUD, officer assignment, document/correction workflows, and FCM device token registration.
  - `PmsPortalScreen` ([pms_portal_screen.dart](file:///c:/Users/UC/StudioProjects/scholarship_hive/lib/pms/pms_portal_screen.dart)): Full-featured `WebView` wrapper around `https://scholarshiphivepms.up.railway.app` with automatic cookie clearing on entry/exit/detach.
  - `PmsNotificationService` ([notification_service.dart](file:///c:/Users/UC/StudioProjects/scholarship_hive/lib/pms/services/notification_service.dart)): FCM + `flutter_local_notifications` high-importance channel and deep-link navigation.
  - `PmsBiometricService` ([biometric_service.dart](file:///c:/Users/UC/StudioProjects/scholarship_hive/lib/pms/services/biometric_service.dart)): Working Android native `local_auth` integration backed by `FlutterFragmentActivity` in [MainActivity.kt](file:///c:/Users/UC/StudioProjects/scholarship_hive/android/app/src/main/kotlin/com/scholarshiphive/scholarship_hive/MainActivity.kt).
- **Global Floating AI Chatbot (`GlobalChatbot`):** Overlay chat drawer in [main.dart](file:///c:/Users/UC/StudioProjects/scholarship_hive/lib/main.dart#L540-L969) sending `POST /chat` requests to `https://web-production-02b1d.up.railway.app`.

### 4.2 Placeholder, Incomplete & Dead-Code Indicators

| Finding | Location | Evidence / Impact |
| :--- | :--- | :--- |
| **"Coming Soon." Feature Stub** | [scholarship_applications_screen.dart](file:///c:/Users/UC/StudioProjects/scholarship_hive/lib/scholarship_applications_screen.dart#L281) | Main section renders `'Coming Soon.'` and `'Get ready to be inspired.'` with a WhatsApp CTA button instead of actual scholarship application functionality. |
| **Frontend-Only Demo `AdminScreen`** | [admin_screen.dart](file:///c:/Users/UC/StudioProjects/scholarship_hive/lib/admin_screen.dart#L6-L74) | Docstring states *"Frontend-only starter: Local demo student records (not saved to a server)"*. Pre-populated with 4 dummy students (`PMS-1001`–`PMS-1004`), line 469 shows stub snackbar (`"Password reset/setup must be connected to your authentication provider."`), and line 898 displays `"Email / password setup: Not connected"`. |
| **Stubbed External USB Scanner** | [biometric_service.dart](file:///c:/Users/UC/StudioProjects/scholarship_hive/lib/pms/services/biometric_service.dart#L136-L172) | `ExternalUsbScannerProvider.canAuthenticate()` always returns `false` and `authenticate()` always returns `HARDWARE_NOT_CONNECTED`. |
| **4 Unreferenced / Orphaned Dart Files** | [chatbot_screen.dart](file:///c:/Users/UC/StudioProjects/scholarship_hive/lib/chatbot_screen.dart), [neon_background.dart](file:///c:/Users/UC/StudioProjects/scholarship_hive/lib/neon_background.dart), [calling_agent_button.dart](file:///c:/Users/UC/StudioProjects/scholarship_hive/lib/widgets/calling_agent_button.dart), [chatbot_floating_button.dart](file:///c:/Users/UC/StudioProjects/scholarship_hive/lib/widgets/chatbot_floating_button.dart) | Not imported anywhere in `lib/` or `test/`. Superseded by inline `GlobalChatbot` / `GlobalCallingButton` in `lib/main.dart` and inline `_NeonBackground` classes in individual screens. |
| **Build-Time Disabled Voice Button** | [main.dart](file:///c:/Users/UC/StudioProjects/scholarship_hive/lib/main.dart#L323-L367) | `GlobalCallingButton` reads `VAPI_PUBLIC_KEY` and `VAPI_ASSISTANT_ID` via `String.fromEnvironment(...)`. Without `--dart-define` flags, tapping it displays a missing-configuration snackbar. Meanwhile, the unused `calling_agent_button.dart` hardcodes those values. |
| **Hardcoded Record Count in UI** | [pms_student_list_screen.dart](file:///c:/Users/UC/StudioProjects/scholarship_hive/lib/pms/screens/pms_student_list_screen.dart#L101) | Admin header hardcodes `'All Students (250 Records)'` regardless of actual fetched student count. |
| **Stale Starter Smoke Test** | [widget_test.dart](file:///c:/Users/UC/StudioProjects/scholarship_hive/test/widget_test.dart) | Unmodified Flutter counter test (`Icons.add` / `'0'` -> `'1'`) targeting `ScholarshipHiveApp()`, which has no counter and initializes Firebase/Vapi in `main()`. |

---

## 5. Git History, Commit Authenticity & Author Identification

### 5.1 Repository History & Authenticity Analysis
- **Total Commits:** `1` (on `main`; `remotes/origin/main` points to the exact same commit; no other branches or tags exist).
- **Commit Structure:** Single monolithic initial commit (`317457acabdc845ceb6b546264764e0a71d0ca24`) adding 279 entries (`+87,847` insertions). Because there is no incremental commit history, development cadence, code review history, and individual contributor attribution inside the Flutter app cannot be verified from Git history.
- **Timestamp Anomaly:** The commit timestamp (`2026-11-27`) and asset filenames (`WhatsApp-Image-2026-08-*`, `ChatGPT-Image-Aug-*-2026-*`), as well as GitHub API timestamps (`created_at: 2026-11-27T16:00:20Z`), reflect a 2026 calendar environment consistent with the audit date (`2026-12-05`).
- **Commit Signature:** Unsigned (`verification.verified: false`, `reason: "unsigned"` via GitHub API).

### 5.2 First and Latest Commit Authors (Verified)

Because the repository has only **one commit**, the first and latest commit are identical:

| Field | Value (Verified via Local Git & GitHub REST API) |
| :--- | :--- |
| **Commit Role** | First Commit **and** Latest Commit (`HEAD`) |
| **Commit SHA** | `317457acabdc845ceb6b546264764e0a71d0ca24` |
| **Commit Message** | `Initial commit - ScholarshipHive Flutter App` |
| **Git Author / Committer Name** | `Hammad Bhatti` |
| **Git Author / Committer Email** | `hammadbh39@gmail.com` |
| **Verified GitHub Username** | `hammadbh39-hub` |
| **Verified GitHub User ID** | `312942014` (`node_id: U_kgDOEqcdvg`) |
| **GitHub Profile URL** | `https://github.com/hammadbh39-hub` |
| **Commit URL** | `https://github.com/hammadbh39-hub/Scholarship_hive/commit/317457acabdc845ceb6b546264764e0a71d0ca24` |
| **Commit Date (Local / UTC)** | `Fri Nov 27 21:21:35 2026 +0500` (`2026-11-27T16:21:35Z`) |
| **Cryptographic Verification** | Unsigned (`verified: false`) |

### 5.3 Secondary Contributors (Nested `ai_services/` Gitlinks)
- **Git Author / GitHub Username:** `moazzamgml6-cmyk` (`moazzamgml6@gmail.com`)
- **Verified GitHub User ID:** `338166394` (`https://github.com/moazzamgml6-cmyk`, account created `2026-10-05T14:17:38Z`)
- **Commits:**
  - `ai_services/Calling_Agent-main`: `68fa7f3d0a00f14aeaf8665d696b2ae07e03022a` (`2026-10-05 20:28:38 +0500`, `"Add Calling Agent project"`)
  - `ai_services/chat_bot-main`: `6a0936c12f0b72d064739b3d1269b3f23f70a24a` (`2026-10-05 19:44:44 +0500`, `"Initial commit"`)

---

## 6. Code Originality, Template / Reskin & Plagiarism Investigation

### 6.1 Verdict: **Custom Brand-Specific Build (Internally Duplicated & AI-Assisted; Not a Third-Party Reskin)**
Based on file-by-file inspection, string/URL/asset auditing, and web verification:
- **Brand Alignment (Confirmed Match to Real Business):** The app's branding, Lahore/Islamabad/Minchinabad office addresses, CEO/founder references (`Abdul Wahab` / `AbdulWahabTBO`), local assets (`assets/images/Wahab-Bhai.jpg`, `assets/images/onwer.jpeg`), social links, and image URLs (`https://scholarshiphiveedutancy.com/wp-content/uploads/...`) directly match **ScholarshipHive Edutancy** (`scholarshiphive.com` / `scholarshiphiveedutancy.com`).
- **Third-Party App / Marketplace Reskin Check:** **No confirmed match** to any CodeCanyon, ThemeForest, or public third-party Flutter template was found in copyright headers, package names, asset names, or UI architecture.
- **Confirmed Standard Templates / Open-Source Primitives Present:**
  1. **Flutter `flutter create` Scaffold:** `android/`, `ios/`, `linux/`, `macos/`, `windows/`, `web/`, and `test/widget_test.dart` (revision `6a19cca56475dbfba1478ee68d7bd0c2ef891da1`).
  2. **FlutterFire CLI Output:** `lib/firebase_options.dart` (`// File generated by FlutterFire CLI.`).
  3. **Embedded `normalize.css` v7.0.0 (MIT):** Present inside Gradle's committed HTML report (`android/build/reports/problems/problems-report.html`).
  4. **`shadcn/ui` Primitives (MIT) inside Unlinked Gitlink:** `ai_services/Calling_Agent-main/frontend/components/ui/{badge,button,card,input,label,table}.tsx`.
- **Cross-Project Reuse Indicator (Possible Similarity / Sibling Site):**
  - Inside `ai_services/chat_bot-main/app/main.py` (lines 61–69), `CORSMiddleware` allows `https://piicd.com` and `https://www.piicd.com` alongside `https://scholarshiphive.com` and `https://www.scholarshiphive.com`. External search also associates `piicd.com` with study-abroad/scholarship listings. This indicates `chat_bot-main` was likely reused from or shared with a sibling WordPress site (`piicd.com`) by `moazzamgml6-cmyk`.

### 6.2 AI-Generated Code & Asset Indicators
- **AI-Generated Visual Assets:** Multiple tracked images explicitly carry ChatGPT filenames: `assets/images/ChatGPT-Image-Aug-15-2026-07_11_06-AM.png`, `Aug-16`, `Aug-18` (x2), `Aug-19` (and mirrored WordPress URLs).
- **LLM Code-Generation Patterns (Inferred, High Confidence):**
  - **1,395** standardized section banner comments (`// =========================================================`).
  - Extreme vertical wrapping (single widget arguments like `height: 18` or `Text(...)` split across 4–7 lines) inflating raw LOC in `study_in_*.dart` files.
  - Self-contained, zero-abstraction screen generation: each of the 16 country screens re-implements its own `_NeonBackground`, `_buildContact()`, `_buildOffices()`, `_buildFooter()`, color constants, and URL launchers instead of sharing widgets, producing **33,240 cross-file duplicated non-blank lines (44.6%)**.

---

## 7. Security Vulnerabilities, Licensing & Code Quality Findings

### 7.1 Security Findings

| Severity | Finding | Location & Evidence | Risk & Remediation |
| :---: | :--- | :--- | :--- |
| **CRITICAL** | **Hardcoded Default Passwords & Quick-Login Chips in Production UI** | [pms_login_screen.dart](file:///c:/Users/UC/StudioProjects/scholarship_hive/lib/pms/screens/pms_login_screen.dart#L39-L54), [L280-L283](file:///c:/Users/UC/StudioProjects/scholarship_hive/lib/pms/screens/pms_login_screen.dart#L280-L283) | Auto-populates `admin`, `minahil`, and `sajjad.khan` with a hardcoded default password (`P********3!`) and renders 1-tap quick-login chips (`Admin`, `Minahil (BE)`, `Nimra (FE)`, `Student`) targeting the live Railway server. Remove demo pre-fills/chips and rotate all production PMS passwords immediately. |
| **HIGH** | **Hardcoded Vapi Credentials in Dead Client Widget** | [calling_agent_button.dart](file:///c:/Users/UC/StudioProjects/scholarship_hive/lib/widgets/calling_agent_button.dart#L36-L40) | Hardcodes `vapiPublicKey` (`dcf1324e-****`) and `assistantId` (`b3bc85bc-****`) in source control (whereas `main.dart` properly uses `--dart-define`). Delete the orphaned file and rotate keys if needed. |
| **HIGH** | **Hardcoded Default Password & Local Machine Path in Provisioning Script** | [provision_students.py](file:///c:/Users/UC/StudioProjects/scholarship_hive/scripts/provision_students.py#L19-L25) | Hardcodes `DEFAULT_PASSWORD = b"p********3!"` and developer path `..\..\..\Downloads\training-portal-package\...\training_portal.sqlite`. Parameterize DB path via CLI/env and generate unique random temporary passwords or invite tokens. |
| **MEDIUM** | **Debug Keystore Used for Android Release Builds** | [build.gradle.kts](file:///c:/Users/UC/StudioProjects/scholarship_hive/android/app/build.gradle.kts#L36-L38) | `buildTypes.release` uses `signingConfigs.getByName("debug")`. Cannot be published safely to Play Store; configure release keystore via untracked `key.properties`. |
| **MEDIUM** | **PMS Bearer Tokens & Session Cookies Stored in Unencrypted `SharedPreferences`** | [pms_service.dart](file:///c:/Users/UC/StudioProjects/scholarship_hive/lib/pms/services/pms_service.dart#L34-L38), [L281-L288](file:///c:/Users/UC/StudioProjects/scholarship_hive/lib/pms/services/pms_service.dart#L281-L288) | Stores `pms_auth_token_v1` and `pms_session_cookie_v1` in plain `SharedPreferences`. Migrate tokens/cookies to `flutter_secure_storage`. |
| **MEDIUM** | **Hardcoded Staff Usernames & Synthetic Role Logic in Client** | [pms_service.dart](file:///c:/Users/UC/StudioProjects/scholarship_hive/lib/pms/services/pms_service.dart#L251-L259) | Infers role/department from hardcoded usernames (`'admin'`, `'nimra'`, `'minahil'`, `'mujassam'`). Server should always return authoritative user ID, role, and department. |
| **LOW / INFO** | **Unrestricted `JavaScriptMode.unrestricted` in PMS WebView & Static Chatbot Session ID** | [pms_portal_screen.dart](file:///c:/Users/UC/StudioProjects/scholarship_hive/lib/pms/pms_portal_screen.dart#L88), [chatbot_floating_button.dart](file:///c:/Users/UC/StudioProjects/scholarship_hive/lib/widgets/chatbot_floating_button.dart#L31) | `chatbot_floating_button.dart` (dead code) uses static `'flutter_user_001'` session ID; `main.dart`'s `GlobalChatbot` uses millisecond timestamp (low collision risk, better as UUIDv4). |
| **INFO** | **Committed Firebase Client Keys** | [firebase_options.dart](file:///c:/Users/UC/StudioProjects/scholarship_hive/lib/firebase_options.dart), [google-services.json](file:///c:/Users/UC/StudioProjects/scholarship_hive/android/app/google-services.json) | Firebase client API keys (`AIzaSy...`) are public identifiers by design, but should have API key restrictions (Android package + SHA-1, iOS bundle ID, Web HTTP referrers) enforced in Google Cloud Console. |

### 7.2 Licensing Risks
- **Missing Repository License (`HIGH` Legal/Compliance Risk):** The repository has **no `LICENSE` file** (`license: null` on GitHub), meaning all rights are reserved by default (`Copyright © 2026 com.scholarshiphive. All rights reserved.` appears in `macos/Runner/Configs/AppInfo.xcconfig` and `windows/runner/Runner.rc`). External contributors or downstream users have no explicit usage rights.
- **Third-Party Dependencies (`pubspec.lock`):** `120` locked Dart packages (`18` direct). Standard Flutter/Firebase/Google/community plugins (typically BSD-3-Clause, MIT, Apache-2.0); no obvious copyleft (`GPL`/`AGPL`) dependency names observed in direct dependencies, though full transitive license verification via `flutter pub deps` / license checker was not executed.
- **Asset Provenance Risk (`MEDIUM`):** `assets/images/` contains university logos (`Harvard-University.png`, `University-of-Oxford.png`, `Massachusetts-Institute-of-Technology-MIT.png`, `*-seeklogo.png`, etc.) and photos (`WhatsApp-Image-*`, `ChatGPT-Image-*`) with no documented asset license/attribution manifest.

### 7.3 Code Quality & Build Readiness
- **Unlinked Submodules Break Clean Clones:** `ai_services/Calling_Agent-main` and `ai_services/chat_bot-main` are committed as raw gitlinks (`160000`) with **no `.gitmodules`**, and their remotes return `404`. Fresh clones will have empty `ai_services/` folders.
- **Committed Build Artifacts & Backups:** `android/build/reports/problems/problems-report.html` (659 lines) and five `.bak` files (`android/app/build.gradle.kts.bak`, `android/build.gradle.kts.bak`, `android/gradle.properties.bak`, `android/gradle/wrapper/gradle-wrapper.properties.bak`, `android/settings.gradle.kts.bak`) clutter version control. Locally, JVM crash logs (`hs_err_pid*.log`, `replay_pid*.log`) exist in ignored paths, suggesting past Android/Gradle tooling instability.
- **Platform Compatibility Risks:**
  - [notification_service.dart](file:///c:/Users/UC/StudioProjects/scholarship_hive/lib/pms/services/notification_service.dart#L85) calls `Platform.isAndroid` (`dart:io`) without checking `!kIsWeb`, which throws `UnsupportedError` on Flutter Web even though `firebase_options.dart` and `web/` are configured.
  - [biometric_service.dart](file:///c:/Users/UC/StudioProjects/scholarship_hive/lib/pms/services/biometric_service.dart#L144) also uses `Platform.isAndroid` without `kIsWeb`.
  - [build.gradle.kts](file:///c:/Users/UC/StudioProjects/scholarship_hive/android/app/build.gradle.kts#L10-L11) pins `compileSdk = 37` and `ndkVersion = "30.0.16248370"`, and [pubspec.yaml](file:///c:/Users/UC/StudioProjects/scholarship_hive/pubspec.yaml#L22) specifies `sdk: ^3.13.4`—requiring bleeding-edge Android/Dart toolchains.
- **Deprecation Debt:** **1,044 occurrences** of deprecated `.withOpacity(...)` across `lib/*.dart`.
- **Test Coverage:** Only 3 meaningful Dart unit test files (`test/pms_integration_test.dart`, `test/pms_portal_screen_test.dart`, `test/pms_task_biometrics_test.dart`, testing model serialization/URL strings without live HTTP/widget coverage) and 1 Python integration script (`test/test_student_portal_and_provisioning.py`, hardcoded to a local developer SQLite path). `test/widget_test.dart` is broken starter boilerplate. Note: `dart analyze` was invoked during the audit and timed out waiting for the analysis server after >60s, so full compiler/analyzer error counts remain **unverified**.

---

## 8. Repository Visibility & Visibility History

| Check | Status / Finding | Supporting Evidence |
| :--- | :--- | :--- |
| **Current Visibility** | **PUBLIC** | Unauthenticated `GET https://api.github.com/repos/hammadbh39-hub/Scholarship_hive` returned `HTTP 200` on `2026-12-05` with `"private": false` and `"visibility": "public"`. |
| **Creation & Push Timestamps** | Created `2026-11-27T16:00:20Z`; pushed `2026-11-27T16:23:28Z`; updated `2026-11-27T17:27:35Z` | GitHub Repo API JSON (`id: 1474633875`). |
| **Observed Public Activity** | `CreateEvent` (`2026-11-27T16:15:32Z`) and `PushEvent` (`2026-11-27T16:23:29Z`) by `hammadbh39-hub` | `GET https://api.github.com/repos/hammadbh39-hub/Scholarship_hive/events` & `/users/hammadbh39-hub/events/public`. |
| **Visibility Change History (Public $\leftrightarrow$ Private)** | **UNVERIFIABLE** | GitHub's public REST API and local Git metadata do not expose historical repository visibility change events (only owner account security logs or GitHub Enterprise/Organization audit logs record exact dates of `repo.access` public/private toggles). While there is no evidence of a recent private-to-public or public-to-private toggle, prior temporary toggles cannot be ruled out. |
| **Nested `ai_services/` Repos Visibility** | **Private or Deleted (`HTTP 404`)** | Unauthenticated `GET https://api.github.com/repos/moazzamgml6-cmyk/Calling_Agent-main` and `.../chat_bot-main` both returned `HTTP 404 Not Found`. |

---

## 9. Risk Summary & Recommendations

### Priority Risk Matrix
1. **Immediate (Security):** Remove quick-login chips and hardcoded default passwords from `lib/pms/screens/pms_login_screen.dart`; rotate production credentials on `scholarshiphivepms.up.railway.app`; remove hardcoded Vapi keys in `lib/widgets/calling_agent_button.dart` and default password in `scripts/provision_students.py`; move PMS tokens/cookies to `flutter_secure_storage`.
2. **High (Ownership & Reproducibility):** Properly integrate or remove the two broken gitlinks (`ai_services/Calling_Agent-main`, `ai_services/chat_bot-main`) with `.gitmodules` or monorepo commits; add a `LICENSE` file if distribution/collaboration is intended; configure real Android release signing.
3. **Medium (Architecture & Maintainability):** Extract shared UI components (`AppFooter`, `OfficeCards`, `NeonBackground`, `CountryGuideTemplate`) to eliminate ~33,240 lines of duplicated Dart boilerplate; remove orphaned files (`chatbot_screen.dart`, `neon_background.dart`, `widgets/calling_agent_button.dart`, `widgets/chatbot_floating_button.dart`); either connect `AdminScreen` and `StudentPortalScreen` to real backends or remove `AdminScreen` in favor of `lib/pms/`; guard `Platform.isAndroid` with `!kIsWeb`.
4. **Low (Hygiene & Testing):** Delete `.bak` files and `android/build/reports/problems/problems-report.html`; replace `test/widget_test.dart` with real widget tests; update `.withOpacity()` to `.withValues(alpha: ...)`; add CI (`flutter analyze` + `flutter test`).

### Final Recommendation
**Do not release to production in its current state.** While the PMS module (`lib/pms/`) and external AI services demonstrate genuine functional engineering tailored to ScholarshipHive Edutancy, the repository suffers from **critical credential exposure in the PMS login screen**, **broken submodule links**, **missing release signing**, and **severe UI code duplication (~44.6%)** across 16 monolithic country screens. Remediate the hardcoded credentials and release-signing/submodule blockers before any public store deployment or external handover.

---

## PHP Authentication Security Hardening – December 5, 2026

Following the initial repository audit, targeted remediation was performed on the local PHP PMS portal package (`C:\Users\UC\Downloads\training-portal-package\training-portal-package`) to eliminate hardcoded admin authentication bypasses and insecure provisioning defaults.

### 1. Removed Hardcoded Admin Password Bypasses
Removed hardcoded fallback password checks (`in_array($password, ...)`) so admin, officer, and student logins authenticate strictly via `password_verify()` against the stored password hash:
- `portal/api/index.php` (`POST /api/auth/login`)
- `portal/app/auth.php` (`attempt_login()`)

### 2. Updated `portal/admin/provision_students.php`
- Removed hardcoded default student passwords (`$defaultPassword`) and removed password text from rendered HTML output.
- Added required `initial_password` and `confirm_password` (`type="password"`) inputs to the admin web provisioning form.
- Added minimum 8-character password validation and confirmation matching before opening a database transaction.
- Updated CLI provisioning execution to require `PMS_INITIAL_STUDENT_PASSWORD` (minimum 8 characters) from the environment.

### 3. Created Security Tests
Added isolated authentication and provisioning security tests in `C:\Users\UC\Downloads\training-portal-package\training-portal-package`:
- `test_auth_security.php` (standalone PHP test targeting an isolated temporary SQLite database via `TRAINING_PORTAL_SQLITE`)
- `test_php_auth_hardening.py` (Python `unittest` suite verifying static removal of hardcoded bypasses/HTML password leaks and isolated temporary-DB bcrypt authentication behavior)

### 4. Test Results
- **Python security tests (`python test_php_auth_hardening.py`):** **3/3 passed** (`OK`, exit code `0`).
- **Git grep password bypass scan (`portal/`):** **0 matches** for remaining `in_array($password, ...)` bypasses or `$defaultPassword =` assignments.
- **PHP CLI syntax (`php -l`) and PHP integration tests (`test_auth_security.php`):** **Not run** because PHP CLI (`php.exe`) is unavailable on the local Windows machine.

### 5. Deployment Status
- Local files modified only (`C:\Users\UC\Downloads\training-portal-package\training-portal-package`).
- No Git commit or push performed.
- No Railway deployment performed.
- No live database or student records modified.

### 6. Pending Actions
- Run PHP syntax checks (`php -l`) on `portal/api/index.php`, `portal/app/auth.php`, and `portal/admin/provision_students.php` in an environment with PHP 8.1+ installed.
- Run PHP integration tests (`php test_auth_security.php`) in an environment with PHP 8.1+ and `pdo_sqlite` enabled.
- Verify the live `admin` account has a valid `password_hash` in the Railway database (and rotate live admin/staff passwords) before deployment.
- Review GitHub repository privacy for `moazzamgml6-cmyk/scholarshiphivepms` (currently public) and sanitize training documentation files (`README-TRAINING-SETUP.md`, `start-training-portal.bat`).

