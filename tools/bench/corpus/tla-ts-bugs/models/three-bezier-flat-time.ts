import { BezierInterpolant } from "./package/src/math/interpolants/BezierInterpolant.js";

let tested = false;
let result = "";
let expected = "";

export const fastStart = () => {
  const track = new BezierInterpolant(new Float64Array([0, 55]), new Float64Array([0, 1536]), 1);
  track.inTangents = new Float64Array([0, 0, 0.17, 1024]);
  track.outTangents = new Float64Array([0.002, 512, 55, 1536]);
  tested = true;
  result = String(Math.round(track.evaluate(1 / 64)[0]));
  expected = "96";
};

export const linearTime = () => {
  const track = new BezierInterpolant(new Float64Array([0, 0.25]), new Float64Array([0, 1536]), 1);
  track.inTangents = new Float64Array([0, 0, 1 / 6, 1024]);
  track.outTangents = new Float64Array([1 / 12, 512, 0.25, 1536]);
  tested = true;
  result = String(Math.round(track.evaluate(1 / 64)[0]));
  expected = "96";
};

export const markerAtPixel96 = () => !tested || result === expected;
