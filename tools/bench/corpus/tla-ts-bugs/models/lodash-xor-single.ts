import lodash from "./package/lodash.js";

export const run = (n: number) => lodash.xorBy(Array.from({ length: 2 * n }, (_, index) => index), (value: number) => Math.floor(value / 2)).length;