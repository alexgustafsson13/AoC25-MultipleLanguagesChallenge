# Makefile to run all templates

.PHONY: all c python haskell prolog js rust erlang forth r lua swift go

all: c python haskell prolog js rust erlang forth r lua swift go

# Install all languages (Ubuntu).
install_languages:
	make -f install_languages.mk
	
c puzzle1 1:
	gcc Puzzle1_C/puzzle1_c.c -o Puzzle1_C/c_prog && ./Puzzle1_C/c_prog

python puzzle2 2:
	python3 Puzzle2_Python/puzzle2_python.py

haskell puzzle3 3:
	runhaskell Puzzle3_Haskell/puzzle3_haskell.hs

prolog puzzle4 4:
	swipl -s Puzzle4_Prolog/puzzle4_prolog.pl -g main -t halt

js puzzle5 5:
	node Puzzle5_JavaScript/puzzle5_javascript.js

rust puzzle6 6:
	rustc Puzzle6_Rust/puzzle6_rust.rs -o Puzzle6_Rust/rust_prog && ./Puzzle6_Rust/rust_prog

erlang puzzle7 7:
	erlc Puzzle7_Erlang/puzzle7_erlang.erl && erl -noshell -s puzzle7_erlang main -s init stop

forth puzzle8 8:
	gforth Puzzle8_Forth/puzzle8_forth.fs

r puzzle9 9:
	Rscript Puzzle9_R/puzzle9_r.r

lua puzzle10 10:
	lua Puzzle10_LUA/puzzle10_lua.lua

swift puzzle11 11:
	swift Puzzle11_Swift/puzzle11_swift.swift

go puzzle12 12:
	go run Puzzle12_Go/puzzle12_go.go
