# Mobile Top-up

A Flutter app for adding credit to UAE mobile numbers. You can see your
balance, add beneficiaries and top them up.

## Setup

Built with Flutter 3.50.4 and tested on the iOS Simulator only.

```bash
flutter pub get
flutter run
```

## Tests

```bash
flutter test
```

Covers the business rules and two BLoC scenarios.

## Architecture

Clean Architecture style, split by feature:

- **presentation:** screens, widgets and the BLoC
- **domain:** entities, rules, use cases and the repository contract
- **data:** models, remote and local data sources, repository implementation

There is no real backend. A Dio interceptor acts as a mock server.
The last loaded account is cached with shared_preferences and shown
when the server can't be reached.

## Assumptions

- The AED 3 fee is taken from the balance but doesn't count towards
  monthly limits.
- A calendar month is based on the device date.
- Amounts are whole dirhams.
- Nicknames are 1 to 20 characters.
- UAE mobile numbers look like +9715XXXXXXXX.
- The same number can't be added twice.
- To try a verified user, set `isVerified` to true in the mock.

## Known limitations

- Beneficiaries can't be removed.
- The mock keeps data in memory, so it resets on restart.
- Top-ups and new beneficiaries don't work offline.
- The mock doesn't enforce the limits; a real server should.
- No widget or integration tests.
- Not tested on Android.