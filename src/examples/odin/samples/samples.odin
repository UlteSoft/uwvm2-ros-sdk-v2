package samples

sum :: proc(values: []int) -> int {
	result := 0
	for value in values {
		result += value
	}
	return result
}
