import { nearestPointToLine } from "./module.js";

let tested = false;
let result = "";
let expected = "";

const markers = () => ({
  type: "FeatureCollection",
  features: [0, 5].map(x => ({
    type: "Feature", properties: {},
    geometry: { type: "Point", coordinates: [x, 0] }
  }))
});

const measure = (reuse: boolean) => {
  const points = markers();
  const line = (x: number) => ({ type: "LineString", coordinates: [[x, 0], [x, 1]] });
  if (reuse) nearestPointToLine(points, line(1), { units: "degrees" });
  return nearestPointToLine(points, line(0), { units: "degrees" }).properties.dist;
};

export const reused = () => {
  tested = true;
  result = String(measure(true));
  expected = "0";
};

export const fresh = () => {
  tested = true;
  result = String(measure(false));
  expected = "0";
};

export const distanceAtMarker = () => !tested || result === expected;
