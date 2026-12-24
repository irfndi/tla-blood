constexpr int LIMIT = 2;
int count = 0;

void increment() {
    if (count >= LIMIT) {
        return;
    }
    count += 1;
}

bool small() {
    return count < 3;
}
