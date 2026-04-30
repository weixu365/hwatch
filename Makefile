local:
	cp target/release/hwatch ~/.local/bin
	@# Unsigned binaries are often SIGKILL'd under macOS when run from ~/.local/bin; ad-hoc sign fixes it.
	@if [ "$$(uname -s)" = Darwin ]; then codesign -s - --force ~/.local/bin/hwatch; fi
