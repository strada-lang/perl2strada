# perl2strada and cpan2strada: `make`, `make test`, `make install` (PREFIX=/usr/local)
STRADA ?= strada
STRADA_INTERP ?= strada-interp
PREFIX ?= /usr/local
P2S := $(wildcard lib/P2S/*.strada)
C2S := $(wildcard lib/C2S/*.strada)

all: perl2strada cpan2strada

perl2strada: perl2strada.strada $(P2S)
	$(STRADA) -O1 -o $@ perl2strada.strada

cpan2strada: cpan2strada.strada $(P2S) $(C2S)
	$(STRADA) -O1 -o $@ cpan2strada.strada

test: perl2strada
	STRADA='$(STRADA)' STRADA_INTERP='$(STRADA_INTERP)' python3 t/run.py

install: all
	install -d $(DESTDIR)$(PREFIX)/bin
	install -m 755 perl2strada cpan2strada $(DESTDIR)$(PREFIX)/bin

clean:
	rm -f perl2strada cpan2strada lib/P2S/*.o lib/C2S/*.o

.PHONY: all test install clean
