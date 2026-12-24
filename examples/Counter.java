public class Counter {
    static int count = 0;

    public static void increment() {
        if (count >= 2) {
            return;
        }
        count += 1;
    }

    public static boolean small() {
        return count < 3;
    }
}
