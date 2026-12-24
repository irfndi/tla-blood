import convert from "./package/conversions.js";

export const run = (n: number) => [n - 1, n + 7].filter(index =>
  convert.ansi256.rgb([index]).some((channel: number) => channel < 0 || channel > 255)
).length;