import jStat from "./package/dist/jstat.js";

export const run = (n: number) => Math.round(1000 * jStat.pareto.cdf(jStat.pareto.median(n, 2), n, 2));