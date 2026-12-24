import jStat from "./package/dist/jstat.js";

export const run = (n: number) => {
  const rate = 100 + 20 * n;
  const mass = jStat.poisson.pdf(rate, rate);
  let probability = Math.exp(-rate);
  for (let k = 1; k <= rate; k++) probability *= rate / k;
  return Number(Math.abs(mass / probability - 1) < 1e-8);
};