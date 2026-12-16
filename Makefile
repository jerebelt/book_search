FLUTTER ?= flutter

.PHONY: check-env apk ipa

check-env:
	@test -f .env || (echo "Missing .env. Create it with GOOGLE_API_KEY=your_key." >&2; exit 1)
	@grep -qE '^[[:space:]]*GOOGLE_API_KEY[[:space:]]*=[[:space:]]*[^[:space:]#]+' .env || (echo "GOOGLE_API_KEY is missing or empty in .env." >&2; exit 1)

apk: check-env
	$(FLUTTER) build apk --release por $(FLUTTER) build apk --release --dart-define-from-file=.env

ipa: check-env
	$(FLUTTER) build ipa --release
