import { MultiPolygon, Polygon } from "./module.js";

let tested = false;
let result = "";
let expected = "";

export const reuseSecondParcel = () => {
  if (tested) return;
  tested = true;
  const west = new Polygon([[[0, 0], [0, 2], [2, 2], [2, 0], [0, 0]]]);
  const middle = new Polygon([[[4, 0], [4, 2], [6, 2], [6, 0], [4, 0]]]);
  const east = new Polygon([[[8, 0], [8, 2], [10, 2], [10, 0], [8, 0]]]);
  new MultiPolygon([west, middle]);
  const pair = new MultiPolygon([middle, east]);
  result = JSON.stringify(pair.getPolygon(0).getExtent());
  expected = "[4,0,6,2]";
};

export const reuseFirstParcel = () => {
  if (tested) return;
  tested = true;
  const west = new Polygon([[[0, 0], [0, 2], [2, 2], [2, 0], [0, 0]]]);
  const middle = new Polygon([[[4, 0], [4, 2], [6, 2], [6, 0], [4, 0]]]);
  const east = new Polygon([[[8, 0], [8, 2], [10, 2], [10, 0], [8, 0]]]);
  new MultiPolygon([middle, west]);
  const pair = new MultiPolygon([middle, east]);
  result = JSON.stringify(pair.getPolygon(0).getExtent());
  expected = "[4,0,6,2]";
};

export const boundsBelongToParcel = () => !tested || result === expected;
