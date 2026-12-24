const LIMIT: i32 = 2;
static mut COUNT: i32 = 0;

pub fn increment() {
    if COUNT >= LIMIT {
        return;
    }
    COUNT += 1;
}

pub fn small() -> bool {
    COUNT < 3
}
