# perl2strada: `make`, `make test`, `make install` (PREFIX=/usr/local)
STRADA ?= strada
STRADA_INTERP ?= strada-interp
PREFIX ?= /usr/local
SRC := perl2strada.strada $(wildcard lib/P2S/*.strada)

all: perl2strada

perl2strada: $(SRC)
	$(STRADA) -O1 -o $@ perl2strada.strada

test: perl2strada
	STRADA='$(STRADA)' STRADA_INTERP='$(STRADA_INTERP)' python3 t/run.py

install: perl2strada
	install -d $(DESTDIR)$(PREFIX)/bin
	install -m 755 perl2strada $(DESTDIR)$(PREFIX)/bin/perl2strada

clean:
	rm -f perl2strada lib/P2S/*.o

.PHONY: all test install clean
