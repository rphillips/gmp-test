UNIT_DIR = $(HOME)/.config/systemd/user
BIN_DIR = $(HOME)/.local/bin

.PHONY: build install start test run clean

build:
	go build -o gmp-test .

install: build
	mkdir -p $(BIN_DIR) $(UNIT_DIR)
	cp gmp-test $(BIN_DIR)/gmp-test
	cp gmp-test.service $(UNIT_DIR)/gmp-test.service
	systemctl --user daemon-reload

start: install
	systemctl --user start gmp-test

test: start
	journalctl --user -u gmp-test --no-pager -n 10

run: build
	./gmp-test

clean:
	systemctl --user stop gmp-test || true
	rm -f $(UNIT_DIR)/gmp-test.service
	systemctl --user daemon-reload
	rm -f $(BIN_DIR)/gmp-test
	rm -f gmp-test
