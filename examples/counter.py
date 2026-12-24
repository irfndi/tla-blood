count: int = 0


def increment() -> None:
    global count
    if count >= 2:
        return
    count += 1


def small() -> bool:
    return count < 3
