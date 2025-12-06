package main

import (
    "bufio"
    "fmt"
    "os"
)

func main() {
    file, err := os.Open("Puzzle12_Go/input.txt")
    if err != nil {
        fmt.Println("Cannot open input.txt")
        return
    }
    defer file.Close()

    scanner := bufio.NewScanner(file)
    for scanner.Scan() {
        line := scanner.Text()
        fmt.Println(line)
    }
}
