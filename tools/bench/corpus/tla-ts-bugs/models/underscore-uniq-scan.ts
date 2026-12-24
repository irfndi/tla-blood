import uniq from "./package/modules/uniq.js";

export const run = (n: number) => {
  const ids = Array.from({ length: n }, (_, index) => index);
  return uniq(ids.concat(ids));
};