static mut SHARED: i32 = 0;
static mut R1: i32 = 0;
static mut R2: i32 = 0;
static mut P1: i32 = 0;
static mut P2: i32 = 0;

pub fn read1() {
    if P1 != 0 {
        return;
    }
    R1 = SHARED;
    P1 = 1;
}

pub fn write1() {
    if P1 != 1 {
        return;
    }
    SHARED = R1 + 1;
    P1 = 2;
}

pub fn read2() {
    if P2 != 0 {
        return;
    }
    R2 = SHARED;
    P2 = 1;
}

pub fn write2() {
    if P2 != 1 {
        return;
    }
    SHARED = R2 + 1;
    P2 = 2;
}

pub fn noLostUpdate() -> bool {
    P1 != 2 || P2 != 2 || SHARED == 2
}
