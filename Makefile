ZIP :=redirect_grokipedia_to_wikipedia.zip
ICON_SIZES:=16 32 48 64 96 128
ICON_PNG:=$(patsubst %,icons/icon%.png, $(ICON_SIZES))
ICON_SVG:=icons/icon.svg
ICONS:=$(ICON_PNG) $(ICON_SVG)
INKSCAPE:=icons/icon.inkscape.svg
JS:=redirect.js
DEVICE:=$(shell cat device.txt)
IGNORE:=LICENSE.txt Makefile chrome-web-store/ device.txt eslint.config.mjs icons/icon.inkscape.svg $(wildcard *.link.html) package-lock.json package.json product-page/ readme.rst

.PHONY : all
all : $(ZIP)

.PHONY: $(ZIP)
$(ZIP): $(JS) manifest.json $(ICONS)
	zip --filesync --quiet "$@" $^

readme.html : readme.rst
	rst2html $< $@

todo.html : todo.md
	cmark $< > $@

.PHONY: format
format:
	format_json -i 2 manifest.json

.PHONY: eslint
eslint: lint-js

.PHONY: lint-js
lint-js:
	npm exec -- eslint "**/*.js"

.PHONY: install-npm
install-npm:
	npm clean-install
	# npm install web-ext eslint globals

.PHONY: outdated-npm
outdated-npm:
	npm outdated

.PHONY: update-npm
update-npm:
	npm update

.PHONY: web-ext-run
web-ext-run :
	#npm exec -- web-ext run
	npm exec -- web-ext run -t firefox-android --adb-device $(DEVICE) --firefox-apk org.mozilla.fenix

.PHONY: web-ext-build
web-ext-build :
	npm exec -- web-ext build --overwrite-dest --ignore-files $(IGNORE)

.PHONY: web-ext-lint
web-ext-lint :
	npm exec -- web-ext lint

.PHONY: lint-web-ext
lint-web-ext: web-ext-lint

# "When using a program such as Inkscape to create SVG, save your file as a
# 'plain SVG'. Firefox isn't guaranteed to handle special namespaces and may
# not display an icon containing them."
icons/icon.svg : $(INKSCAPE)
	inkscape "$<" --export-plain-svg --export-overwrite --export-filename="$@"

icons/icon%.png: $(INKSCAPE)
	inkscape "$<" --export-overwrite --export-filename="$@" --export-width=$* --export-height=$*

.PHONY : clean
clean :
	rm -f -- $(ZIP) $(ICON_SVG) $(ICON_PNG)
