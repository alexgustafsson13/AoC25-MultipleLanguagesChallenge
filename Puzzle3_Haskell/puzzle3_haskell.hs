import System.IO

main :: IO ()
main = do
    contents <- readFile "Puzzle3_Haskell/input.txt"
    let ls = lines contents

    -- Process ls here
    print ls
