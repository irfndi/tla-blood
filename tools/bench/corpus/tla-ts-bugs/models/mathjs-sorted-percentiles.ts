import math from "./package/src/defaultInstance.js";

export const run = (n: number) => {
  const column = Array.from({ length: n }, (_, index) => [index]);
  return math.quantileSeq(column, n, true);
};