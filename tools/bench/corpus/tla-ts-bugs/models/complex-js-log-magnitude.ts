import Complex from "./package/src/complex.js";

export const run = (n: number) => {
  const side = 10 ** (32 * n);
  const result = new Complex(side, side).log().re;
  return Number.isFinite(result) ? Math.round(result / Math.LN10) : 0;
};