public class LostUpdate {
    static int shared = 0;
    static int r1 = 0;
    static int r2 = 0;
    static int p1 = 0;
    static int p2 = 0;

    public static void read1() {
        if (p1 != 0) {
            return;
        }
        r1 = shared;
        p1 = 1;
    }

    public static void write1() {
        if (p1 != 1) {
            return;
        }
        shared = r1 + 1;
        p1 = 2;
    }

    public static void read2() {
        if (p2 != 0) {
            return;
        }
        r2 = shared;
        p2 = 1;
    }

    public static void write2() {
        if (p2 != 1) {
            return;
        }
        shared = r2 + 1;
        p2 = 2;
    }

    public static boolean noLostUpdate() {
        return p1 != 2 || p2 != 2 || shared == 2;
    }
}
