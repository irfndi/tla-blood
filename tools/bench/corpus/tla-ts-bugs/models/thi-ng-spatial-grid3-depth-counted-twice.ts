import { SpatialGrid3 } from "./module.js";

let tested = false;
let result = "";
let expected = "";

const findPin = (z: number) => {
  const grid = new SpatialGrid3([0, 0, 0], [8, 8, 8], 4);
  grid.set([1, 1, z], "pin");
  return grid.queryValues([1, 1, z], 0.5, 1).join(",");
};

export const upperLayer = () => {
  tested = true;
  result = findPin(5);
  expected = "pin";
};

export const firstLayer = () => {
  tested = true;
  result = findPin(1);
  expected = "pin";
};

export const pinIsInRange = () => !tested || result === expected;
