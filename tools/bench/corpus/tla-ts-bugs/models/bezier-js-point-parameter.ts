import { Bezier } from "./package/src/bezier.js";

export const run = (n: number) => {
  const curve = new Bezier(0, 0, 50, 0, 100, 0);
  try {
    return Math.round(100 * Number(curve.on({ x: n * 10, y: 0 }, 0.01)));
  } catch (error) {
    if (error instanceof ReferenceError) return -1;
    throw error;
  }
};