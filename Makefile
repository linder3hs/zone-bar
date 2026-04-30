.PHONY: build bundle run dev clean

build:
	swift build -c release

bundle: build
	mkdir -p ZoneBar.app/Contents/MacOS
	cp .build/release/ZoneBar ZoneBar.app/Contents/MacOS/
	cp Resources/Info.plist ZoneBar.app/Contents/

run: bundle
	open ZoneBar.app

dev:
	swift run

clean:
	rm -rf .build ZoneBar.app
