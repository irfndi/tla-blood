import math from "./package/src/defaultInstance.js";

export const run = (n: number) => {
  const data = Array(n).fill(7);
  return [math.partitionSelect(data, n - 1), data];
};