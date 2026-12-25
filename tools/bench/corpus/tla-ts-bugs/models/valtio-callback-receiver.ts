import { proxyMap } from "./package/src/vanilla/utils/proxyMap.ts";

export const run = (n: number) => {
  const rows = proxyMap(Array.from({ length: n }, (_, i) => [i, 1] as const));
  const sum = { value: 0 };
  rows.forEach(function (this: typeof sum, value) {
    if (this) this.value += value;
  }, sum);
  return sum.value;
};