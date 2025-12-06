read_lines(File, Lines) :-
    setup_call_cleanup(open(File, read, Stream),
        read_stream(Stream, Lines),
        close(Stream)).

read_stream(Stream, []) :-
    at_end_of_stream(Stream).

read_stream(Stream, [Line|Rest]) :-
    \+ at_end_of_stream(Stream),
    read_line_to_string(Stream, Line),
    read_stream(Stream, Rest).

main :-
    read_lines('Puzzle4_Prolog/input.txt', Lines),
    writeln(Lines).
