import linear from "./package/src/linear.js";

export const run = (n: number) => linear([3 * n, 2 * n, n, 0], [30, 20, 10])(n);