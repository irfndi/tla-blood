import math from "./package/src/defaultInstance.js";

export const run = (n: number) => {
  const offset = 1e10;
  const result = math.corr([offset - n, offset, offset + n], [-n, 0, n]);
  return Number(Math.abs(result - 1) < 1e-12);
};