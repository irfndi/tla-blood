import jStat from "./package/dist/jstat.js";

export const run = (n: number) => {
  const median = jStat.uniform.median(n, n + 4);
  return Number.isNaN(median) ? -1 : median;
};