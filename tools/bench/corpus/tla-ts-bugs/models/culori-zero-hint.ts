import { interpolate } from "./package/src/index.js";

export const run = (n: number) => Math.round(10 * interpolate(["black", 0, "white"])(n / 10).r);