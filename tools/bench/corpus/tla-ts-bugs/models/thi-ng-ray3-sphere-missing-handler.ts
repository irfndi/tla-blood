import { intersects } from "./module.js";

let tested = false;
let result = "";
let expected = "";

export const cameraRay = () => {
  tested = true;
  result = String(intersects.callable(
    { type: "ray3", dim: 3, pos: [0, 0, 0], dir: [0, 0, 1] },
    { type: "sphere", dim: 3, pos: [0, 0, 5], r: 2 }
  ));
  expected = "true";
};

export const planRay = () => {
  tested = true;
  result = String(intersects.callable(
    { type: "ray", dim: 2, pos: [0, 0], dir: [0, 1] },
    { type: "circle", dim: 2, pos: [0, 5], r: 2 }
  ));
  expected = "true";
};

export const pairHasHandler = () => !tested || result === expected;
