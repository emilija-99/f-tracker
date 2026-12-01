# F-Tracker

A free, open source monthly budget tracker for **Android** and the **web**.

F-Tracker answers three questions every month: what am I going to spend, what did I actually spend, and how much am I saving.

> Status: early development (Phase 1). Not ready for everyday use yet.

## Features (planned)

- **Monthly plan:** a table of fixed monthly expenses (electricity, building upkeep, internet, …) that repeats every month. Predefined and custom categories.
- **Daily spending:** quick entries of what you spent and on what.
- **Income** tracking.
- **Savings plan:** goals, monthly contributions, and predictions for the coming months.
- **Statistics:** by category, by day, and by month; planned vs actual.
- **Several currencies**, converted automatically to your main currency.
- **Your own budget month:** start it on the 1st, on payday, or any other day.
- **Export** to Excel (.xlsx) and Markdown (.md).
- **Offline-first**, with sync between devices through an email account.
- No ads, no tracking, no paywalled features.

## Roadmap

1. **Phase 1, local MVP:** categories, monthly plan, daily spending, income, monthly summary, Excel and Markdown export.
2. **Phase 2, account and sync:** email sign-up, sync across devices, multiple currencies.
3. **Phase 3, statistics and savings:** charts and savings predictions; Google Play release.
4. **Later:** Google sign-in, iOS, recurring expenses, budget alerts, bank statement import.

## Tech stack

[Flutter](https://flutter.dev) (Android + web from one codebase), Riverpod, Drift/SQLite for local storage, and [Supabase](https://supabase.com) for accounts and sync.

## Design

Monochrome and minimal: black accents on white, Inter for text and JetBrains Mono for labels and numbers (both bundled under the SIL Open Font License, see `assets/fonts`). Theme and chart style live in `lib/app/theme.dart`.

## Development

Requires the Flutter SDK (stable channel).

```sh
flutter pub get
flutter run -d chrome     # web
flutter run               # Android device or emulator
flutter test
flutter analyze
```

## Support the project

F-Tracker is free. If it helps you, you can support its development on [Ko-fi](https://ko-fi.com/notesfromthetechstack).

## License

[GNU Affero General Public License v3.0](LICENSE). You may use, change, and share F-Tracker, but changed versions (including ones run as a website) must also be published under the AGPL-3.0.
