import { create, setAxisAngle, getAxisAngle } from "./package/src/quat.js";

export const run = (n: number) => {
  const rotation = setAxisAngle(create(), [0, 1, 0], n / 10000);
  return Math.round(10000 * getAxisAngle([0, 0, 0], rotation));
};