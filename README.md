# Book Search

A Flutter app for discovering books with the Google Books API. Search by title,
author, or ISBN, explore categories, open book details, and keep a personal list
of favorites on your device.

## Features

- Search the Google Books catalog by title, author, or ISBN.
- Filter results by genre, including fiction, fantasy, science fiction,
  mystery, biography, and more.
- Browse paginated results as you scroll.
- View book information such as the cover, authors, description, publication
  year, page count, categories, and rating when available.
- Save and remove favorites, then switch between Explore and Favorites.
- Handle loading, empty, and error states in the search and favorites views.

## Screenshots

Screenshots will be added soon.

<!--
Once screenshots are committed under docs/screenshots/, replace the note above
with something like:

| Explore and search | Book details | Favorites |
| --- | --- | --- |
| ![Explore and search](docs/screenshots/explore.png) | ![Book details](docs/screenshots/details.png) | ![Favorites](docs/screenshots/favorites.png) |
-->

## Built with

- Flutter and Dart
- BLoC/Cubit for presentation state
- Clean Architecture with data, domain, and presentation layers
- GetIt for dependency injection
- Dio for HTTP requests to Google Books, with interceptors for API key
  injection, network error mapping, and debug logging
- Flutter Secure Storage for locally saved favorites

## Getting started

### Requirements

- Flutter SDK and the platform toolchains required by Flutter
- A Google Books API key
- `make` for the optional build shortcuts

### Configure the API key

Create a `.env` file in the project root:

```dotenv
GOOGLE_API_KEY=your_google_books_api_key
```

The `.env` file is ignored by Git. The app expects `GOOGLE_API_KEY` to be set
when it starts.

> **Security:** Flutter assets are bundled into the client application, so the
> `.env` file and API key can be extracted from a built app. This setup keeps
> the key out of source control; it does not make the key secret. Restrict the
> key in Google Cloud to the required API and application identifiers, and use
> a backend if the key must remain confidential.

### Run locally

```sh
flutter pub get
flutter run
```

## Build release packages

The Makefile checks that `.env` exists and contains a non-empty
`GOOGLE_API_KEY` before starting a build:

```sh
make apk
make ipa
```

- APK output: `build/app/outputs/flutter-apk/`
- IPA output: `build/ios/ipa/`

Creating an IPA requires macOS and valid Xcode signing configuration. You can
also run the Flutter build commands directly:

```sh
flutter build apk --release
flutter build ipa --release
```

For local runs, use the Makefile targets to read `.env` automatically:

```sh
make run       # Mobile or desktop target selected by Flutter
make run-web   # Chrome
make test
make build-web
make apk
make ipa
```

VS Code launch configurations are also available for mobile and Chrome. Both
read `GOOGLE_API_KEY` from `.env` through `--dart-define-from-file=.env`.

For CI native builds, provide `.env` from your CI secret store before running
the build. Web builds should pass `GOOGLE_API_KEY` with `--dart-define`. Do not
commit the real `.env` file.

## Project structure

```text
lib/
├── core/                 # Shared book model, user/favorites domain and UI
├── features/
│   ├── book_detail/      # Book details presentation
│   └── books_search/     # Search data, domain, and presentation
├── injection/            # Dependency registration
├── network/              # HTTP client and network error handling
└── theme/                # App theme
```

