import math from "./package/src/defaultInstance.js";

export const run = (n: number) => {
  const inputs = Array.from({ length: n }, (_, index) => [index]);
  return [math.concat(...inputs), inputs];
};