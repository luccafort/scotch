.PHONY: build run test app clean

build:
	swift build

run:
	swift run Scotch

test:
	swift test

app:
	./scripts/bundle-app.sh

clean:
	rm -rf .build build
