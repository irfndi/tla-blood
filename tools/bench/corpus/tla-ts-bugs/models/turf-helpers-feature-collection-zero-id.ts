import { featureCollection, point } from "./module.js";

let tested = false;
let result = "";
let expected = "";

export const collectionId = () => {
  tested = true;
  result = String(JSON.stringify(featureCollection([point([10, 30])], { id: 0 }).id));
  expected = "0";
};

export const markerId = () => {
  tested = true;
  result = String(JSON.stringify(point([10, 30], {}, { id: 0 }).id));
  expected = "0";
};

export const keepsZero = () => !tested || result === expected;
