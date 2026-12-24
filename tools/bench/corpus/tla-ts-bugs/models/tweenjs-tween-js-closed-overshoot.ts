import Interpolation from "./package/src/Interpolation.ts";

export const run = (n: number) => {
  const value = Interpolation.CatmullRom([0, n, 9, 3, 0], 1.25);
  return Number.isFinite(value) ? value : -1;
};