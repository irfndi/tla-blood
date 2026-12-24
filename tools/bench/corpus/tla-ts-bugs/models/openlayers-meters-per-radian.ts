import Projection from "./package/src/ol/proj/Projection.js";

let tested = false;
let result = "";
let expected = "";

export const angularGrid = () => {
  tested = true;
  result = String(new Projection({code: "angular", units: "radians"}).getMetersPerUnit());
  expected = "6370997";
};

export const metricGrid = () => {
  tested = true;
  result = String(new Projection({code: "metric", units: "m"}).getMetersPerUnit());
  expected = "1";
};

export const unitMatchesArcLength = () => !tested || result === expected;
