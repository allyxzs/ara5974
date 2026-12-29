CRYSTAL ?= crystal
.PHONY: build test demo grafico serve assets check clean
build:
	$(CRYSTAL) build src/main.cr -o bin/ara5974-bin
test:
	$(CRYSTAL) spec
demo:
	./bin/ara5974 demo
grafico:
	./bin/ara5974 grafico assets/grafico.svg
serve:
	./bin/ara5974 serve
assets:
	python3 tools/make_assets.py
check:
	$(CRYSTAL) tool format --check src spec
	$(CRYSTAL) spec
	./bin/ara5974 demo
	./bin/ara5974 grafico /tmp/ara5974-grafico.svg
	diff assets/grafico.svg /tmp/ara5974-grafico.svg
	$(CRYSTAL) build src/main.cr -o /tmp/ara5974-bin
clean:
	rm -f bin/ara5974-bin
