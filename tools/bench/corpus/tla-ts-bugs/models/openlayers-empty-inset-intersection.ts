import { buffer, intersects } from "./package/src/ol/extent.js";

let tested = false;
let result = "";
let expected = "";

export const narrowSelection = () => {
  tested = true;
  result = String(intersects(buffer([0, 0, 1, 4], -1), [0, 0, 4, 4]));
  expected = "false";
};

export const wideSelection = () => {
  tested = true;
  result = String(intersects(buffer([0, 0, 4, 4], -1), [0, 0, 4, 4]));
  expected = "true";
};

export const intersectionRequiresSharedPoint = () => !tested || result === expected;
