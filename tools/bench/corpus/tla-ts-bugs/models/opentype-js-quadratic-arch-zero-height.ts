import Path from "./module.js";

let tested = false;
let result = "";
let expected = "";

export const lowArch = () => {
  const path = new Path();
  path.moveTo(0, -20);
  path.quadTo(20, 30, 40, -20);
  tested = true;
  result = String(path.getBoundingBox().y2);
  expected = "5";
};

export const highArch = () => {
  const path = new Path();
  path.moveTo(0, -20);
  path.quadTo(20, 40, 40, -20);
  tested = true;
  result = String(path.getBoundingBox().y2);
  expected = "10";
};

export const includesPeak = () => !tested || result === expected;
