local lines = {}

for line in io.lines("Puzzle10_lua/input.txt") do
    table.insert(lines, line)
end

for _, l in ipairs(lines) do
    print(l)
end
