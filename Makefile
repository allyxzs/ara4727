CRYSTAL ?= crystal
.PHONY: build test demo grafico serve assets check clean
build:
	$(CRYSTAL) build src/main.cr -o bin/ara4727-bin
test:
	$(CRYSTAL) spec
demo:
	./bin/ara4727 demo
grafico:
	./bin/ara4727 grafico assets/grafico.svg
serve:
	./bin/ara4727 serve
assets:
	python3 tools/make_assets.py
check:
	$(CRYSTAL) tool format --check src spec
	$(CRYSTAL) spec
	./bin/ara4727 demo
	./bin/ara4727 grafico /tmp/ara4727-grafico.svg
	diff assets/grafico.svg /tmp/ara4727-grafico.svg
	$(CRYSTAL) build src/main.cr -o /tmp/ara4727-bin
clean:
	rm -f bin/ara4727-bin
