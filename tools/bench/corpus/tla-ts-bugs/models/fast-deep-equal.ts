import equal from "./package/es6/index.js";

let isEqual = true;
let isSameArray = true;

export const compare = (isMissing: boolean, didChange: boolean) => {
  const last = isMissing ? NaN : 2;
  const left = [1, last];
  const right = [didChange ? 3 : 1, last];
  isSameArray = equal(left, right);
  isEqual = equal(new Float64Array(left), new Float64Array(right));
};

export const sameReadings = () => isEqual === isSameArray;