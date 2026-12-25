import { closestPointRect } from "./module.js";

let tested = false;
let result = "";
let expected = "";

export const farCursor = () => {
  tested = true;
  result = String(closestPointRect([15, 1], [0, 0], [10, 10]).join(","));
  expected = "10,1";
};

export const nearCursor = () => {
  tested = true;
  result = String(closestPointRect([10.5, 1], [0, 0], [10, 10]).join(","));
  expected = "10,1";
};

export const sameEdgePoint = () => !tested || result === expected;
