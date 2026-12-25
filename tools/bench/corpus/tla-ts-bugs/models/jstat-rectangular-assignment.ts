import jStat from "./package/dist/jstat.js";

export const run = (n: number) => {
  const row = [Array(n).fill(0)];
  const column = Array.from({ length: n }, () => [0]);
  const entries = Array(n).fill(1);
  jStat.sliceAssign(row, { row: 0 }, entries);
  jStat.sliceAssign(column, { col: 0 }, entries);
  return row[0].filter(Boolean).length + column.filter(cell => cell[0]).length;
};