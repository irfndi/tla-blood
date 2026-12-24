shared = 0
r1 = 0
r2 = 0
p1 = 0
p2 = 0


def read1() -> None:
    global r1, p1
    if p1 != 0:
        return
    r1 = shared
    p1 = 1


def write1() -> None:
    global shared, p1
    if p1 != 1:
        return
    shared = r1 + 1
    p1 = 2


def read2() -> None:
    global r2, p2
    if p2 != 0:
        return
    r2 = shared
    p2 = 1


def write2() -> None:
    global shared, p2
    if p2 != 1:
        return
    shared = r2 + 1
    p2 = 2


def no_lost_update() -> bool:
    return (p1 != 2) or (p2 != 2) or (shared == 2)
