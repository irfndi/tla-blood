import lodash from "./package/lodash.js";

export const run = (n: number) => {
  const source = new BigInt64Array(n).fill(1n);
  const copy = lodash.cloneDeep(source);
  source[0] = 0n;
  return copy instanceof BigInt64Array ? copy.filter(value => value === 1n).length : 0;
};