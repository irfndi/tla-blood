import { getPathLength, getDistance } from "./module.js";

let tested = false;
let result = "";
let expected = "";

export const eastboundRoad = () => {
  tested = true;
  result = String(getPathLength([[0, 0], [0.001, 0]], (from, to) => getDistance(from, to) + (from[0] > to[0] ? 150 : 0)));
  expected = "111";
};

export const directDistance = () => {
  tested = true;
  result = String(getPathLength([[0, 0], [0.001, 0]]));
  expected = "111";
};

export const eastboundLength = () => !tested || result === expected;
