import { alignmentQuat } from "./module.js";

let tested = false;
let result = "";
let expected = "";

export const reverseArrow = () => {
  tested = true;
  const q = alignmentQuat([1, 0, 0], [-1, 0, 0]);
  result = String(Math.round(q[3] * q[3] + q[0] * q[0] - q[1] * q[1] - q[2] * q[2]));
  expected = "-1";
};

export const keepArrow = () => {
  tested = true;
  const q = alignmentQuat([1, 0, 0], [1, 0, 0]);
  result = String(Math.round(q[3] * q[3] + q[0] * q[0] - q[1] * q[1] - q[2] * q[2]));
  expected = "1";
};

export const arrowPointsAtTarget = () => !tested || result === expected;
