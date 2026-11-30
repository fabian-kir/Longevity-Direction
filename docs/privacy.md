# Privacy Policy — Longevity Direction

_Effective 30 November 2026_

Longevity Direction is an iPhone and Apple Watch app for health, training and nutrition. It was built to keep your data on your device. This page explains what the app does with your data, and the few cases where something leaves your device.

## The short version

- **No account, no developer server, no cloud sync.** Everything you enter is stored only on your iPhone.
- **No analytics, no advertising, no tracking.** The app has no analytics or advertising SDKs, and it never links your data with data from other companies.
- **Apple Health data never leaves your device.** It is not sent to the developer, to OpenRouter or to anyone else, and it is never used for advertising.
- **Two optional online lookups:**
  - **Open Food Facts**, when you scan a barcode or search for a food.
  - **OpenRouter**, only if you add your own API key **and** allow sharing with AI.

## Data stored on your device

The app stores the following in its own storage on your iPhone, without iCloud sync:

- training sessions and your exercise library
- meals, nutrition entries and meal photos
- bloodwork panels you enter
- symptoms, if you use Digestion Insights
- your settings

The OpenRouter API key, if you add one, is kept in the iOS Keychain.

The developer cannot see any of this data, because none of it is sent to the developer.

## Apple Health

With your permission, the app **reads** from Apple Health:

- steps, active energy and exercise minutes
- heart rate, resting heart rate and heart-rate variability
- VO₂ max
- body weight and waist circumference
- blood pressure
- sleep and workouts
- your date of birth and sex

It uses this data to estimate your biological age and to show what most needs your attention.

With your permission, the app **writes** to Apple Health:

- your guided workouts, with their intervals, effort ratings and the GPS route of outdoor workouts
- blood-pressure readings you enter
- glucose values from bloodwork you enter

All of this happens on your device. Health data is not sent over the network, not shared with third parties and not used for advertising or marketing. You can change these permissions at any time in the Health app under Sharing → Apps.

## Location

During an outdoor guided workout, the app uses your location while it is in use to record the route. The route is saved with the workout in Apple Health and goes nowhere else.

## Apple Watch

The Watch app reads your heart rate during a guided workout, gives live coaching and saves the workout to Apple Health. It exchanges workout status with your iPhone directly through Apple's WatchConnectivity.

## Open Food Facts (barcodes and food search)

When you scan a barcode or search for a food, the app sends **the barcode number or your search text** to [Open Food Facts](https://world.openfoodfacts.org), a free, open food database. The app adds no photos, no health data and no account. As with any internet request, Open Food Facts also receives your IP address and the app's name and version. The camera image used to read the barcode stays on your device. Open Food Facts handles requests under its own [privacy policy](https://world.openfoodfacts.org/privacy), which lists IP addresses and logs of visits as kept for 3 years.

## AI features via OpenRouter (optional, off by default)

Some features use AI:

- estimating nutrition from a meal photo
- drawing an icon for a new exercise
- naming the muscle groups an exercise trains

These features only work if you:

1. add **your own** [OpenRouter](https://openrouter.ai) API key in Settings, **and**
2. tap **Allow** on the screen that explains what will be shared.

Until both are done, the app sends nothing to OpenRouter.

When they are on, the app sends:

- **Meal photos**, with location and other metadata removed, for nutrition estimation.
- **Exercise names**, for the icon and the muscle groups.

Each request also carries your OpenRouter API key, so OpenRouter can link it to your OpenRouter account, and, as with any internet request, your IP address.

No Apple Health data, bloodwork, symptoms or other personal data is sent.

OpenRouter passes each request to an AI model provider to produce the answer. OpenRouter picks the model for nutrition estimates and muscle groups; exercise icons are drawn by Google's Gemini image model. The app asks OpenRouter to use only providers that don't store requests or train on them. OpenRouter itself doesn't train on requests, but it and some providers may keep a request when needed for abuse detection, security, billing or legal reasons. Because you use your own OpenRouter account, your requests are subject to [OpenRouter's privacy policy](https://openrouter.ai/privacy) and your account's privacy settings.

You can stop sharing at any time under **Settings → OpenRouter → Stop sharing with AI**, or remove the key. Meal photos taken while sharing is off stay on your device until you allow sharing or delete them.

## Notifications

Reminders are scheduled locally on your iPhone. No push service is involved.

## Export and deletion

- **Export:** Settings → Export creates a JSON file of your data. You decide where to share it.
- **Delete:** Settings → Delete all local data removes the app's stored data. Deleting the app removes it as well. Data the app saved to Apple Health stays in Health, where you can delete it.

## Children

The app is not directed at children under 13 and does not knowingly collect data from them. It collects nothing on any server.

## Changes

If this policy changes, the new version will be published at this address with a new effective date. If the app ever starts sending something new to OpenRouter, the app will ask for your consent again.

## Contact

For questions about privacy, please open an issue at [github.com/fabian-kir/Longevity-Direction/issues](https://github.com/fabian-kir/Longevity-Direction/issues).
