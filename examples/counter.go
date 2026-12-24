package counter

var count int = 0

func Increment() {
	if count >= 2 {
		return
	}
	count += 1
}

func Small() bool {
	return count < 3
}
