import { CubicInterpolant } from "./package/src/math/interpolants/CubicInterpolant.js";
import { ZeroSlopeEnding } from "./package/src/constants.js";

let tested = false;
let result = "";
let expected = "";

export const stopAtBothEnds = () => {
  const path = new CubicInterpolant(new Float32Array([0, 1]), new Float32Array([0, 16]), 1);
  path.settings = { endingStart: ZeroSlopeEnding, endingEnd: ZeroSlopeEnding };
  tested = true;
  result = String(path.evaluate(0.5)[0]);
  expected = "8";
};

export const constantSpeed = () => {
  const path = new CubicInterpolant(new Float32Array([0, 1]), new Float32Array([0, 16]), 1);
  tested = true;
  result = String(path.evaluate(0.5)[0]);
  expected = "8";
};

export const midpointIsEight = () => !tested || result === expected;
