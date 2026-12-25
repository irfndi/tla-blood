import { SymmetricMatrix } from "./package/src/index.js";

export const run = (n: number) => {
  const matrix = SymmetricMatrix.ones(n + 1);
  const mask = Array.from({ length: n + 1 }, (_, index) => index === 0);
  return matrix.applyMask(mask).to2DArray();
};