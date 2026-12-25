import { grahamScan2 } from "./module.js";

let tested = false;
let result = "";
let expected = "";

export const unorderedMarks = () => {
  tested = true;
  result = String(grahamScan2([[0,0],[0,4],[0,2],[0,1]]));
  expected = "0,0,0,4";
};

export const orderedMarks = () => {
  tested = true;
  result = String(grahamScan2([[0,0],[0,1],[0,2],[0,4]]));
  expected = "0,0,0,4";
};

export const distinctDirections = () => {
  tested = true;
  result = String(grahamScan2([[0,0],[1,0],[-50000001,50000000],[-50000000,49999999]]));
  expected = "0,0,1,0,-50000001,50000000,-50000000,49999999";
};

export const repeatedMarks = () => {
  tested = true;
  result = String(grahamScan2([[1,2],[1,6],[1,2],[3,2],[1,4],[1,4]]));
  expected = "1,2,3,2,1,6";
};

export const nearbyMark = () => {
  tested = true;
  result = String(grahamScan2([[0,0],[0.0001,0],[0,4],[0,0.001],[-1,0.1]]));
  expected = "0,0,0.0001,0,0,4,-1,0.1";
};

export const steepCorners = () => {
  tested = true;
  const step = 400000000000000;
  const points = [[0,0],[7,19*step],[1,4*step],[0,2*step],[2,6*step],[0,17*step]];
  result = String(grahamScan2(points));
  expected = "0,0,7,7600000000000000,0,6800000000000000";
};

export const almostVertical = () => {
  tested = true;
  const points = [
    [0,0], [0,4800000], [0,3400000],
    [3e-10,3400000], [-3e-10,3400000], [9e-10,600000]
  ];
  result = String(grahamScan2(points));
  expected = "0,0,9e-10,600000,0,4800000,-3e-10,3400000";
};

export const hullSpansMarks = () => !tested || result === expected;
