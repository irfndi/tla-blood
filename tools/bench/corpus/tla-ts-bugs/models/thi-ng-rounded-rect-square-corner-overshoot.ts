import { roundedRect } from "./module.js";

let tested = false;
let result = "";
let expected = "";

export const inset = () => {
  tested = true;
  result = roundedRect([0,0],[24,16],[4,-2,4,4]).segments[1].geo.points[1].join(",");
  expected = "24,0";
};

export const square = () => {
  tested = true;
  result = roundedRect([0,0],[24,16],[4,0,4,4]).segments[1].geo.points[1].join(",");
  expected = "24,0";
};

export const edgeEndsAtCorner = () => !tested || result === expected;
