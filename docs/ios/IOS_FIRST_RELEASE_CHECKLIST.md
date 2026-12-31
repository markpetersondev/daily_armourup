# iOS first release checklist (v1.0.0)

One page to track the first App Store release: what's done and what's left, in order.
Status checked on this Mac on 31 Dec 2026. Where this page and the older docs disagree,
this page is newer.

- How-to for each App Store Connect step: [APP_STORE_RELEASE.md](APP_STORE_RELEASE.md)
- Requirements background: [IOS_REQUIREMENTS.md](IOS_REQUIREMENTS.md)

✅ = done ⬜ = to do ⚠️ = works, but needs a look

---

## Next steps, in order

1. ⬜ Confirm your **Apple Developer Program** membership is active
2. ⬜ **Upgrade Flutter** to 3.41 or later, which also does the **UIScene migration**
3. ⬜ **Decide on the crisis note** in Rescue
4. ⬜ **Test the app** on the iPhone simulator, an iPad simulator and a real iPhone
5. ⬜ Fill in **App Store Connect**: app record, listing, age rating, App Privacy
6. ⬜ **Take the screenshots**
7. ⬜ **Build and upload** with `flutter build ipa`, then test with **TestFlight**
8. ⬜ **Submit for review**, then release

Details for each are below.

---

## 1. App code and project ✅

| | Item | Notes |
|---|---|---|
| ✅ | App name "Armour Up Daily" everywhere | Home screen, onboarding, About |
| ✅ | Bundle ID `com.hustlebluprint.armourupdaily`, team `SGA7JNW87Z` | Confirm the team is your paid account (step 2.1) |
| ✅ | App icon, 1024px with no transparency | |
| ✅ | Branded launch screen | Brand green `#123D2B` |
| ✅ | Minimum iOS 15.0 | Xcode project and Podfile. Podfile raises older plugins to 15.0 |
| ✅ | iPhone only, portrait only | |
| ✅ | Encryption declared as not used | `ITSAppUsesNonExemptEncryption = false`, so App Store Connect skips the export question |
| ✅ | Privacy manifest | `ios/Runner/PrivacyInfo.xcprivacy`: no tracking, no data collected |
| ✅ | No network use; fonts and content bundled | Matches "Data Not Collected" |
| ✅ | Scripture is the BSB (public domain), credited in Profile | |
| ✅ | Open-source and font licences page | Profile → About |
| ✅ | Privacy Policy link in the app | Profile → About |
| ✅ | Help & FAQ and Contact us in Profile | Contact us fills in the app version |
| ✅ | Reset all app data erases everything | Also clears unfinished onboarding answers (fixed 31 Dec) |
| ✅ | Features that don't work are removed or hidden | Journal lock removed; reminders, ambient sound and crisis note hidden |
| ✅ | Accessibility: labels, tap targets, contrast, large text | `test/accessibility_test.dart` |
| ✅ | Analyzer clean, 72 tests pass | 31 Dec 2026 |
| ✅ | iOS release build succeeds with Xcode 27.3 | 31 Dec 2026, manifest included |
| ✅ | App launches on the iOS 27 simulator | 31 Dec 2026, iPhone 17 |

## 2. Accounts and tools

| | Item | Notes |
|---|---|---|
| ⬜ | **2.1 Apple Developer Program** ($99/year) is active | Needed to upload and use TestFlight. Approval can take a few days |
| ✅ | macOS 27.3 and Xcode 27.3 | Already on this Mac. Meets the April 2027 iOS 27 SDK rule |
| ⬜ | **2.2 Upgrade Flutter** from 3.38.5 to 3.41+ | `flutter upgrade`. Needed for 2.3, and `flutter build ios --simulator` currently fails with Xcode 27 even though Xcode's own build works |
| ⚠️ | **2.3 UIScene migration** | The app launches today in "legacy" mode. Apple is phasing that out, so migrate: Flutter 3.41+ does it automatically ([IOS_SETUP.md](IOS_SETUP.md) step 4.1). Then rerun tests and the simulator check |
| ✅ | CocoaPods 1.17.0 | |

## 3. Decisions

| | Item | Notes |
|---|---|---|
| ⬜ | **Crisis note in Rescue** | Built but hidden. Rescue covers temptation, anxiety and negative thoughts, and App Review looks closely at that. Recommended: turn it on for v1 ([IOS_SETUP.md](IOS_SETUP.md) step 4.9) |
| ⬜ | **Publisher name** | The privacy policy says "Mark Peterson" and the copyright line says "2026 Mark Peterson". Make sure it matches the seller name on your Apple Developer account |
| ⬜ | **EU trader status** | Trader shows your address, phone and email on EU listings. See [APP_STORE_RELEASE.md](APP_STORE_RELEASE.md) step 1 |

## 4. Website pages ✅

| | Item | Notes |
|---|---|---|
| ✅ | Privacy policy is live and matches the app | https://markpetersondev.github.io/armour-up-privacy/ (updated 15 Nov 2026) |
| ✅ | Support page is live, with FAQ and contact | https://markpetersondev.github.io/armour-up-privacy/support.html |

## 5. Testing

You don't need a physical iPad. The app is iPhone-only, but App Review may run it on an
iPad, where it shows in an iPhone-sized window. The iPad simulator is enough to check that.

| | Item | Notes |
|---|---|---|
| ⬜ | **iPhone simulator**, full pass | Onboarding, Home, Rescue (every category), Scripture, Journal, Practices, Focus, Prayers, Armour, Progress, Profile |
| ⬜ | **iPad simulator** (iPad Pro 11-inch) | Launches, nothing cut off or broken |
| ⬜ | **Real iPhone** through TestFlight | Same pass as the simulator |
| ⬜ | Airplane mode | Everything works with no connection |
| ⬜ | Focus timer in the background | iOS suspends apps quickly. Lock the phone mid-session and check the time is right on return |
| ⬜ | Reset all app data | Everything erased, back to onboarding with empty answers |
| ⬜ | Dark mode and large text | Settings → Display & Brightness, and Text Size |
| ⬜ | VoiceOver quick pass | Main buttons are read out sensibly |
| ⬜ | Contact us and Privacy Policy links | Mail opens with the version filled in; the policy opens in Safari |

## 6. App Store Connect

Step-by-step instructions are in [APP_STORE_RELEASE.md](APP_STORE_RELEASE.md).

| | Item | Notes |
|---|---|---|
| ⬜ | Accept agreements | Business section |
| ⬜ | Create the app record | Name Armour Up Daily, bundle ID above, SKU `armourupdaily-ios` |
| ⬜ | Store listing text | Ready to paste in [APP_STORE_RELEASE.md](APP_STORE_RELEASE.md) step 5 |
| ⬜ | Category: Lifestyle | Secondary is optional |
| ⬜ | Privacy Policy URL and Support URL | The two links in section 4 |
| ⬜ | Age rating questionnaire | Answer honestly about the temptation and addiction topics. Shared Location and Dating questions are both "no" |
| ⬜ | App Privacy: **Data Not Collected** | Matches the privacy manifest |
| ⬜ | App Review notes | Ready to paste in [APP_STORE_RELEASE.md](APP_STORE_RELEASE.md) step 11 |

## 7. Screenshots (later)

| | Item | Notes |
|---|---|---|
| ⬜ | 6.9" iPhone, 1320×2868 | iPhone 17 Pro Max simulator. 3 to 10 images |
| ⬜ | 6.3" iPhone, 1206×2622 | iPhone 17 simulator |
| ✅ | iPad screenshots | Not needed: the app is iPhone-only |

Suggested screens: Home, Rescue, Scripture, Armour and Progress. Fill in realistic sample
content first, set the status bar to 9:41, and don't show real journal text. The commands
are in [APP_STORE_RELEASE.md](APP_STORE_RELEASE.md) step 8.

## 8. Build, upload and submit

| | Item | Notes |
|---|---|---|
| ⬜ | Version is `1.0.0+1` in `pubspec.yaml` | Raise the build number (`+2`, `+3`, …) for every later upload |
| ⬜ | `flutter clean && flutter pub get && flutter build ipa --release` | Not yet tried on this Mac; do it after the Flutter upgrade |
| ⬜ | Validate and distribute | Open `build/ios/archive/Runner.xcarchive` in Xcode → Validate App → Distribute App |
| ⬜ | Install from TestFlight and run section 5 again | |
| ⬜ | Choose **Manually release** | So you pick the launch day |
| ⬜ | Submit for review | Usually 1–3 days. Allow a week for a first app |
| ⬜ | Release, then install from the App Store and check once more | |

## After launch

- Send the NIV permission request to Biblica, if you still want the NIV
- Reminders, ambient sound and backup are in [POST_MVP_BACKLOG.md](../product/POST_MVP_BACKLOG.md)
- Watch crashes and reviews in App Store Connect and Xcode Organizer
