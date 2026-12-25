import { centerOfMass } from "./module.js";

let tested = false;
let wantedX = 0;
let wantedY = 0;
let x = 0;
let y = 0;

const outer = [[0, 0], [10, 0], [10, 10], [0, 10], [0, 0]];
const hole = [[6, 2], [6, 4], [8, 4], [8, 2], [6, 2]];

export const centerOfSquareWithHole = () => {
  tested = true;
  wantedX = 4916667;
  wantedY = 5083333;
  const center = centerOfMass({ type: "Polygon", coordinates: [outer, hole] }).geometry.coordinates;
  x = Math.round(center[0] * 1000000);
  y = Math.round(center[1] * 1000000);
};

export const centerOfPlainSquare = () => {
  tested = true;
  wantedX = 5000000;
  wantedY = 5000000;
  const center = centerOfMass({ type: "Polygon", coordinates: [outer] }).geometry.coordinates;
  x = Math.round(center[0] * 1000000);
  y = Math.round(center[1] * 1000000);
};

export const centroidAccountsForHole = () => !tested || (x === wantedX && y === wantedY);
