import Fraction from "./package/src/fraction.js";

export const run = (n: number) => {
  const denominator = 10n ** BigInt(40 * n);
  return Number(new Fraction(denominator + 1n, denominator).valueOf() === 1);
};