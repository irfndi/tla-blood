import jStat from "./package/dist/jstat.js";

export const run = (n: number) => {
  const density = jStat.beta.pdf(0, 1, 510 + n);
  return Number.isNaN(density) ? -1 : Math.round(density);
};