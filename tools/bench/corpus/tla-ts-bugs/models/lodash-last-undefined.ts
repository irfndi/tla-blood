import lodash from "./package/lodash.js";

export const run = (n: number) => lodash.lastIndexOf(Array.from({ length: n }, (_, index) => index), undefined);