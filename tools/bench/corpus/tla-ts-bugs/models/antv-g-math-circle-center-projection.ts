import { arcNearestPoint } from "./module.js";

let tested = false;
let result = "";
let expected = "";

export const atCenter = () => {
  tested = true;
  result = (() => { const p = arcNearestPoint(0, 0, 5, 5, 0, 0, Math.PI / 2, 0, 0); return String(p.x * p.x + p.y * p.y); })();
  expected = "25";
};

export const onRim = () => {
  tested = true;
  result = (() => { const p = arcNearestPoint(0, 0, 5, 5, 0, 0, Math.PI / 2, 3, 4); return String(p.x * p.x + p.y * p.y); })();
  expected = "25";
};

export const squaredRadius = () => !tested || result === expected;
