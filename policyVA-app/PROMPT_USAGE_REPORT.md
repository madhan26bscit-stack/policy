# Prompt Usage Report — PolicyVA

| Prompt | Summary | Commits |
|---|---|---|
| Prompt 1 | Scaffold `policyVA-app` Flutter project, `shared_preferences`, legal navy/slate theme | 1–2 |
| Prompt 2 | 6 sample workplace policy reference topics (`PolicyTopic`, `sample_policies.dart`) | 3–4 |
| Prompt 3 | 6 sample policy acknowledgement log entries relative to today | 5–6 |
| Prompt 4 | Pure date helper functions (`startOfDay`, `isOverdue`, `isDueToday`, `daysLeft`, `formatDueLabel`) | 7 |
| Prompt 5 | `PolicyState` (`ChangeNotifier`) for entries, search, filters, CRUD, toggle, counts | 8 |
| Prompt 6 | `SharedPreferences` JSON persistence & corrupt/missing data fallback | 9–10 |
| Prompt 7 | Form validation (`PolicyValidators`) | 11 |
| Prompt 8 | Reusable `PolicyTextField`, `PolicyButton` (44x44), and `StatusBadge` | 12–13 |
| Prompt 9 | `WelcomeScreen` with branding, tagline, icon, and navigation buttons | 14 |
| Prompt 10 | `PolicyLogBoardScreen` with summary, search, filter chips, list, and FAB | 15–16 |
| Prompt 11 | Enhanced `PolicyEntryCard` with category badge, notes preview, 44x44 toggle, delete | 17 |
| Prompt 12 | Pure grouping helper (`groupPolicyEntries`) and `SectionHeader` | 18–19 |
| Prompt 13 | `AddEditEntryScreen` with create/edit modes, chips, notes, validation | 20 |
| Prompt 14 | Due date picker defaulting to tomorrow, blocking past dates, short date format | 21 |
| Prompt 15 | Wire card tap-to-edit and trash/long-press delete confirmation | 22 |
| Prompt 16 | Toggle acknowledgement UI: green check, strikethrough title, `AcknowledgedAt` | 23 |
| Prompt 17 | `PolicyReferenceScreen` & `PolicyTopicDetailScreen` with Quick Summary view | 24–25 |
| Prompt 18 | Dynamic summary count chips with tap-to-filter and tap-again-to-clear | 26 |
| Prompt 19 | Overdue red left border, due-today orange, acknowledged green faded | 27 |
| Prompt 20 | Empty state with action button, pull-to-refresh, animations, portrait lock | 28–29 |
| Prompt 21 | Bug fixes: double-tap save guard, long title overflow, local timestamp parsing | 30 |
| Prompt 22 | Unit tests for `date_helpers` and `groupPolicyEntries` | 31–32 |
| Prompt 23 | Startup loading indicator and full navigation flow | 33 |
| Prompt 24 | `README.md` (5 sections) and `PROMPT_USAGE_REPORT.md` | 34–35 |
| Prompt 25 | Web-only APK download button (`kIsWeb` + conditional import), `web/` shell, final docs | 36–40 |
