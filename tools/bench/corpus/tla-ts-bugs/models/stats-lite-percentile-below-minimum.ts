import stats from "./package/stats.js";

let tested = false;
let low = 0;
let highTested = false;
let high = 0;

export const checkLowPercentile = () => {
  tested = true;
  low = stats.percentile([100, 200], 0.1);
};

export const checkHighPercentile = () => {
  highTested = true;
  high = stats.percentile([100, 200], 0.9);
};

export const percentileStaysInData = () =>
  (!tested || low === 100) && (!highTested || high === 200);
