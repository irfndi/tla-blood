import Projection from "./package/src/ol/proj/Projection.js";
import { getPointResolution } from "./package/src/ol/proj.js";

let tested = false;
let result = "";
let expected = "";

export const degreeReadout = () => {
  tested = true;
  result = getPointResolution(new Projection({code: "local", units: "m"}), 1, [0, 0], "degrees").toFixed(9);
  expected = "0.000008993";
};

export const meterReadout = () => {
  tested = true;
  result = getPointResolution(new Projection({code: "local", units: "m"}), 1, [0, 0], "m").toFixed(9);
  expected = "1.000000000";
};

export const resolutionUsesRequestedUnit = () => !tested || result === expected;
