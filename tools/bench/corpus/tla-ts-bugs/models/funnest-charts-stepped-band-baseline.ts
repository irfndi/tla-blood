import { areaPath } from "./module.js";

let tested = false;
let result = "";
let expected = "";

export const steppedBand = () => {
  tested = true;
  result = areaPath([{ x: 0, y: 1 }, { x: 4, y: 3 }], [{ x: 0, y: 2 }, { x: 4, y: 4 }], "stepAfter");
  expected = "M0,1H4V3L4,4V2H0Z";
};

export const flatBaseline = () => {
  tested = true;
  result = areaPath([{ x: 0, y: 1 }, { x: 4, y: 3 }], 5, "stepAfter");
  expected = "M0,1H4V3L4,5L0,5Z";
};

export const edgesFollowSamples = () => !tested || result === expected;
