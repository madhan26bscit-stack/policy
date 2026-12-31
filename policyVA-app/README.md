# PolicyVA

## 1. Application Name
**PolicyVA** (`policyva_app`)

## 2. Application ID
`com.example.policyva_app` *(standard Flutter package identifier; no `android/app/build.gradle` was generated because Flutter CLI is not installed in this environment).*

## 3. Application Features
- **Welcome Screen**: Branded entry point with PolicyVA shield/document icon and quick navigation to the Policy Log and Policy Reference.
- **Policy Log Board**: Displays today's date, `"X of Y acknowledged"` summary, dynamic filter chips (`All`, `Overdue`, `Today`, `Upcoming`, `Acknowledged`), search bar, pull-to-refresh, and a floating `+` button.
- **Add / Edit Policy Entries**: Form with inline validation (title >= 3 chars, required department/category, required acknowledged-by, past-date blocking for new entries), due date picker defaulting to tomorrow, and double-tap save guard.
- **Acknowledgement Toggle & Delete**: `44x44` tap-target toggle circle with green check, strikethrough title, `AcknowledgedAt` timestamp, and confirmation alert before deletion.
- **Policy Reference**: 6 workplace policy topics (Code of Conduct, Data Privacy, Anti-Harassment/POSH, Health & Safety, IT/Acceptable Use, Attendance & Leave) with search, category chips, Quick Summary view, and full detail view.
- **Local Persistence**: JSON serialization via `SharedPreferences` with graceful fallback on missing or corrupt data.

## 4. End Users
- **Employees & Staff**: Understand workplace policies in plain language and track/acknowledge assigned policies on time.
- **HR, Legal & Compliance Teams**: Monitor acknowledgement status across departments, identify overdue policies, and maintain an audit-friendly log.

## 5. Technical Flow
1. **Startup (`main.dart`)**: Locks portrait orientation, initializes `SharedPreferences`, shows a loading indicator while `PolicyState.loadFromStorage()` loads persisted JSON entries (or seeds sample data).
2. **State Management (`PolicyState`)**: `ChangeNotifier` managing entries, search query, status filters, counts, CRUD operations, and `SharedPreferences` persistence.
3. **Date & Grouping Helpers (`date_helpers.dart`, `policy_grouping.dart`)**: Pure functions normalizing dates to start-of-day, ensuring completed entries are never overdue, and grouping/sorting entries.
4. **UI Layer (`screens/`, `widgets/`)**: Legal navy/slate theme with teal/gold accents and green/orange/red status indicators.
5. **Web & Android Release**: Conditional import (`apk_download_stub.dart` / `apk_download_web.dart`) powers the `kIsWeb` APK download button on `WelcomeScreen`. Run `flutter build apk --release`, copy to `web/policyVA-1.0.0.apk` and `apk/policyVA-1.0.0.apk`, then `flutter build web` and serve `build/web` on localhost.
