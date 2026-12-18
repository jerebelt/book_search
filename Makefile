FLUTTER ?= flutter

.PHONY: check-env run run-web test build-web apk ipa analyze

check-env:
	@test -f .env || (echo "Missing .env. Create it with GOOGLE_API_KEY=your_key." >&2; exit 1)
	@grep -qE '^[[:space:]]*GOOGLE_API_KEY[[:space:]]*=[[:space:]]*[^[:space:]#]+' .env || (echo "GOOGLE_API_KEY is missing or empty in .env." >&2; exit 1)

run: check-env
	$(FLUTTER) run --dart-define-from-file=.env

run-web: check-env
	$(FLUTTER) run -d chrome --dart-define-from-file=.env

test: check-env
	$(FLUTTER) test --dart-define-from-file=.env

build-web: check-env
	$(FLUTTER) build web --release --dart-define-from-file=.env

apk: check-env
	$(FLUTTER) build apk --release --dart-define-from-file=.env

ipa: check-env
	$(FLUTTER) build ipa --release --dart-define-from-file=.env

analyze:
	$(FLUTTER) analyze
