import { PerspectiveFrustum as _PerspectiveFrustum } from "./module.js";

let tested = false;
let result = "";
let expected = "";

export const saveShifted = () => {
  tested = true;
  const copy = new _PerspectiveFrustum({fov: Math.PI / 2, aspectRatio: 1, xOffset: 0.5, yOffset: -0.25}).clone();
  result = String(copy.xOffset) + "," + String(copy.yOffset);
  expected = "0.5,-0.25";
};

export const saveCentered = () => {
  tested = true;
  const copy = new _PerspectiveFrustum({fov: Math.PI / 2, aspectRatio: 1}).clone();
  result = String(copy.xOffset) + "," + String(copy.yOffset);
  expected = "0,0";
};

export const offsetsSurvive = () => !tested || result === expected;
