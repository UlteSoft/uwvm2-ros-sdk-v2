package main

import "core:fmt"
import "samples"

main :: proc() {
	values := make([dynamic]int)
	defer delete(values)
	append(&values, 3, 5, 7)
	fmt.println("Odin sample total:", samples.sum(values[:]))
}
