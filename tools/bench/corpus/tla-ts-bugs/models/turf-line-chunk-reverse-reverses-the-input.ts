import { lineChunk } from "./module.js";

let tested = false;
let start = "";

const makeRoute = () => ({
  type: "Feature",
  properties: {},
  geometry: { type: "LineString", coordinates: [[0, 0], [0, 1], [0, 3]] },
});

export const chunkFromTheEnd = () => {
  tested = true;
  const route = makeRoute();
  lineChunk(route, 100, { reverse: true });
  start = route.geometry.coordinates[0].join(",");
};

export const chunkFromTheStart = () => {
  tested = true;
  const route = makeRoute();
  lineChunk(route, 100);
  start = route.geometry.coordinates[0].join(",");
};

export const routeKeepsItsDirection = () => !tested || start === "0,0";
