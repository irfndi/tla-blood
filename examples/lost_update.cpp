int shared = 0;
int r1 = 0;
int r2 = 0;
int p1 = 0;
int p2 = 0;

void read1() {
    if (p1 != 0) {
        return;
    }
    r1 = shared;
    p1 = 1;
}

void write1() {
    if (p1 != 1) {
        return;
    }
    shared = r1 + 1;
    p1 = 2;
}

void read2() {
    if (p2 != 0) {
        return;
    }
    r2 = shared;
    p2 = 1;
}

void write2() {
    if (p2 != 1) {
        return;
    }
    shared = r2 + 1;
    p2 = 2;
}

bool noLostUpdate() {
    return p1 != 2 || p2 != 2 || shared == 2;
}
