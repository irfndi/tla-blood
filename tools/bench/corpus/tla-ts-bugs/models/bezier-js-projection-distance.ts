import { Bezier } from "./package/src/bezier.js";

export const run = (n: number) => Math.round(new Bezier(0, 0, 500, 0, 1000, 0).project({ x: -n, y: 0 }).d);