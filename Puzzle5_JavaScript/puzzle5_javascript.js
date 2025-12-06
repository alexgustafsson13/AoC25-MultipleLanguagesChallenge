const fs = require("fs");

function main() {
    const lines = fs.readFileSync("Puzzle5_JavaScript/input.txt", "utf8")
        .trim()
        .split("\n");

    // Process lines here
    console.log(lines);
}

main();
