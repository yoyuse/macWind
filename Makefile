all: install

app:
	xcodebuild

install: app
	-killall macWind
	rm -Rf ~/Library/Input\ Methods/macWind.app
	cp -Rp build/Release/macWind.app ~/Library/Input\ Methods
