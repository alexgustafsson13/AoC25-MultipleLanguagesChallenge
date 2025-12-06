-module(puzzle7_erlang).
-export([main/0]).

main() ->
    {ok, Bin} = file:read_file("Puzzle7_Erlang/input.txt"),
    Lines = string:split(binary_to_list(Bin), "\n", all),
    io:format("~p~n", [Lines]).
