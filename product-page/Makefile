readme.html: readme.rst
	rst2html "$<" "$@"

.PHONY: copy-link
copy-link : link.txt
	xsel -b < link.txt
