import Matrix from "./package/src/matrix.js";

export const run = (n: number) => {
  const rows = Array.from({ length: n }, () => [0, 0]);
  return Number(new Matrix([...rows, [1, 0]]).isEchelonForm());
};