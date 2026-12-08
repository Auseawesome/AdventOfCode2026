package main

import (
	"fmt"
	"os"
	"strconv"
	"strings"
)

func main() {
	data, err := os.ReadFile("data.txt")
	if err != nil {
		panic(err)
	}

	lines := strings.Split(string(data), "\n")

	pass_string := lines[0][6:]
	pass_start, err := strconv.ParseInt(lines[1][16:], 10, 32)
	if err != nil {
		panic(err)
	}
	pass_end, err := strconv.ParseInt(lines[2][17:], 10, 32)
	if err != nil {
		panic(err)
	}

	needed_length := int(pass_start + pass_end)
	current_pos := 0
	for len(pass_string) < needed_length {
		for i := current_pos * 2; i >= current_pos; i-- {
			pass_string = pass_string + pass_string[i:i+1]
		}
		current_pos++
	}

	fmt.Println(pass_string[pass_start-1 : needed_length-1])
}
