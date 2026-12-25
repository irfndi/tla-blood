import { PerspectiveFrustum as _PerspectiveFrustum } from "./module.js";

let tested = false;
let result = "";
let expected = "";

export const shiftView = () => {
  tested = true;
  const camera = new _PerspectiveFrustum({fov: Math.PI / 2, aspectRatio: 1, xOffset: 0.5});
  result = String(Math.round(1000 * camera.getPixelDimensions(1000, 1000, 1).x));
  expected = "2";
};

export const centerView = () => {
  tested = true;
  const camera = new _PerspectiveFrustum({fov: Math.PI / 2, aspectRatio: 1});
  result = String(Math.round(1000 * camera.getPixelDimensions(1000, 1000, 2).x));
  expected = "4";
};

export const pixelWidthMatchesSpan = () => !tested || result === expected;
