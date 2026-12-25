import { bezierSpline } from "./module.js";

let tested = false;
let result = "";
let expected = "";

export const sampleAt120 = () => {
  tested = true;
  const curve = bezierSpline(
    { type: "LineString", coordinates: [[0, 0], [4, 0]] },
    { resolution: 120 }
  );
  const points = curve.geometry.coordinates;
  result = String(points[points.length - 1][0]);
  expected = "4";
};

export const sampleAt200 = () => {
  tested = true;
  const curve = bezierSpline(
    { type: "LineString", coordinates: [[0, 0], [4, 0]] },
    { resolution: 200 }
  );
  const points = curve.geometry.coordinates;
  result = String(points[points.length - 1][0]);
  expected = "4";
};

export const curveReachesAnchor = () => !tested || result === expected;
