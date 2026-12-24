import { isDeepEqual } from "./package/packages/remeda/src/isDeepEqual.ts";

export const run = (n: number) => {
  const values = Array.from({ length: n }, (_, index) => index);
  const forward = new Set(values);
  return isDeepEqual(forward, new Set(values.reverse()));
};