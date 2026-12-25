import jStat from "./package/dist/jstat.js";

export const run = (n: number) => jStat.pareto.mean(n, 2);