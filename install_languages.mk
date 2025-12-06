# Makefile to install multiple programming languages on Ubuntu
# Don't run script that you don't understand, or as Arthur Weasley said:
# “Never trust anything that can think for itself if you can't see where it keeps its brain.”

.PHONY: all c python haskell prolog javascript rust erlang forth r lua swift go

# Default target
all: c python haskell prolog javascript rust erlang forth r lua swift go

# Install C (GCC)
c:
	sudo apt update
	sudo apt install -y build-essential

# Install Python
python:
	sudo apt update
	sudo apt install -y python3

# Install Haskell (GHC)
haskell:
	sudo apt update
	sudo apt install -y ghc

# Install Prolog (SWI-Prolog)
prolog:
	sudo apt update
	sudo apt install -y swi-prolog

# Install JavaScript (Node.js and NPM)
javascript:
	sudo apt update
	sudo apt install -y nodejs npm

# Install Rust
rust:
	curl --proto '=https' --tlsv1.2 -sSf https://sh.rustup.rs | sh
	source ~/.bashrc

# Install Erlang
erlang:
	sudo apt update
	sudo apt install -y erlang

# Install Forth (gforth)
forth:
	sudo apt update
	sudo apt install -y gforth

# Install R
r:
	sudo apt update
	sudo apt install -y r-base

# Install Lua
lua:
	sudo apt update
	sudo apt install -y lua5.3

# Install Swift
swift:
	curl -O https://download.swift.org/swiftly/linux/swiftly-$(uname -m).tar.gz && \
	tar zxf swiftly-$(uname -m).tar.gz && \
	./swiftly init --quiet-shell-followup && \
	. "${SWIFTLY_HOME_DIR:-$HOME/.local/share/swiftly}/env.sh" && \
	hash -r
	sudo apt-get -y install gnupg2 libcurl4-openssl-dev libpython3-dev


# Install Go (Golang)
go:
	sudo apt update
	sudo apt install -y golang-go