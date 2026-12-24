public static class Counter {
    static int count = 0;

    public static void Increment() {
        if (count >= 2) {
            return;
        }
        count += 1;
    }

    public static bool Small() {
        return count < 3;
    }
}
