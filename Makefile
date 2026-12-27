CRYSTAL ?= crystal
.PHONY: build test demo grafico serve assets check clean
build:
	$(CRYSTAL) build src/main.cr -o bin/ara5081-bin
test:
	$(CRYSTAL) spec
demo:
	./bin/ara5081 demo
grafico:
	./bin/ara5081 grafico assets/grafico.svg
serve:
	./bin/ara5081 serve
assets:
	python3 tools/make_assets.py
check:
	$(CRYSTAL) tool format --check src spec
	$(CRYSTAL) spec
	./bin/ara5081 demo
	./bin/ara5081 grafico /tmp/ara5081-grafico.svg
	diff assets/grafico.svg /tmp/ara5081-grafico.svg
	$(CRYSTAL) build src/main.cr -o /tmp/ara5081-bin
clean:
	rm -f bin/ara5081-bin
