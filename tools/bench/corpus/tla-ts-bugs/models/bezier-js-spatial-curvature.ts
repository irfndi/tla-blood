import { Bezier } from "./package/src/bezier.js";

export const run = (n: number) => {
  const curve = new Bezier(0, 0, n, 1, 2, n, 2, 0, n);
  const value = curve.curvature(0.5).k;
  return Number.isFinite(value) ? value : -1;
};