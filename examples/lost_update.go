package lostupdate

var shared int = 0
var r1 int = 0
var r2 int = 0
var p1 int = 0
var p2 int = 0

func Read1() {
	if p1 != 0 {
		return
	}
	r1 = shared
	p1 = 1
}

func Write1() {
	if p1 != 1 {
		return
	}
	shared = r1 + 1
	p1 = 2
}

func Read2() {
	if p2 != 0 {
		return
	}
	r2 = shared
	p2 = 1
}

func Write2() {
	if p2 != 1 {
		return
	}
	shared = r2 + 1
	p2 = 2
}

func NoLostUpdate() bool {
	return p1 != 2 || p2 != 2 || shared == 2
}
