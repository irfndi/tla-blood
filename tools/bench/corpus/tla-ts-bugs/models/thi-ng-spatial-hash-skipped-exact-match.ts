import { SpatialHash2 } from "./module.js";

let tested = false;
let result = "";
let expected = "";

export const rightMarker = () => {
  const grid = new SpatialHash2({ capacity: 4, buckets: 8 });
  grid.add([1, 2], 7);
  grid.add([2, 2], 8);
  tested = true;
  result = String(grid.closestValue([2, 2]));
  expected = "8";
};

export const leftMarker = () => {
  const grid = new SpatialHash2({ capacity: 4, buckets: 8 });
  grid.add([1, 2], 7);
  grid.add([2, 2], 8);
  tested = true;
  result = String(grid.closestValue([1, 2]));
  expected = "7";
};

export const exactMarkerWins = () => !tested || result === expected;
