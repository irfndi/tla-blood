import jStat from "./package/dist/jstat.js";

export const run = (n: number) => {
  const values = jStat.gauss_elimination([[-2, 0], [0, 1]], [[-2 * n], [1]]);
  return Number.isFinite(values[0]) ? values[0] : 0;
};