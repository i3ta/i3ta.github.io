.PHONY: build watch serve

build:
	opam exec --switch=. -- dune build ./web/main.bc.js

watch:
	opam exec --switch=. -- dune build --watch ./web/main.bc.js

serve:
	npx browser-sync start \
		--server static \
		--server _build/default/web \
		--files 'static/**/*' '_build/default/web/main.bc.js' \
		--port 3000 \
		--no-open
