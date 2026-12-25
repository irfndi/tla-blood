import jStat from "./package/dist/jstat.js";

export const run = (n: number) => {
  const density = jStat.kumaraswamy.pdf;
  return Number(density(-n, 2, 2) === 0) + Number(density(1 + n, 2, 2) === 0);
};