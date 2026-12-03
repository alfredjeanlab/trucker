.PHONY: check build test clean

check:
	cargo fmt
	prosecop claude@5/strings.txt .
	prosecop claude@5/identifiers.txt .
	prosecop claude@5/docs.txt --exclude '**/README.md' .
	cargo clippy --all-targets -- -D warnings
	cargo test

build:
	cargo build --release

test:
	cargo test

clean:
	cargo clean
