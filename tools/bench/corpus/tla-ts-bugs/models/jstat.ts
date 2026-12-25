import jStat from "./package/dist/jstat.js";

let percentile = 0;
let expected = 0;

export const score = (rank: 50 | 75, reverse: boolean) => {
  percentile = jStat.percentile(reverse ? [4, 2] : [2, 4], rank / 100);
  expected = 2 + 2 * rank / 100;
};

export const scoreMiddlePair = () => {
  percentile = jStat.percentile([1, 2, 3, 4], 0.5);
  expected = 2.5;
};

export const interpolatesLastPair = () => percentile === expected;
