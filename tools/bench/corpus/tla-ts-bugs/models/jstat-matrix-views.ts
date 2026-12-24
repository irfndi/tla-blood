import jStat from "./package/dist/jstat.js";

export const run = (n: number) => {
  const matrix = Array.from({ length: n }, (_, row) =>
    Array.from({ length: n }, (_, column) => row === column ? n + 1 : 1)
  );
  return jStat.matrixmult(jStat(matrix), jStat(matrix.map(row => [row[0]]))).toArray();
};