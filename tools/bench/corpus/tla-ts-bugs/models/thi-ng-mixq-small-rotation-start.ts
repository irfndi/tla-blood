import { mixQ } from "./module.js";

let tested = false;
let result = "";
let expected = "";

export const firstFrame = () => {
  tested = true;
  const end = [0, 0, 0.0004, Math.sqrt(1 - 0.0004 * 0.0004)];
  result = String(mixQ([], [0, 0, 0, 1], end, 0)[2]);
  expected = "0";
};

export const halfwayFrame = () => {
  tested = true;
  const end = [0, 0, 0.0004, Math.sqrt(1 - 0.0004 * 0.0004)];
  result = String(mixQ([], [0, 0, 0, 1], end, 0.5)[2]);
  expected = "0.0002";
};

export const rotationFollowsTime = () => !tested || result === expected;
