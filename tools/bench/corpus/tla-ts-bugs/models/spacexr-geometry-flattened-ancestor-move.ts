import { setWorldPosition } from "./module.js";

let tested = false;
let result = "";
let expected = "";

export const flattenedBase = () => {
  tested = true;
  const orientation = { x: 0, y: 0, z: 0.6, w: 0.8 };
  const base = { orientation, scale: { x: 0, y: 1, z: 1 } };
  const child = { parent: { orientation, parent: base } };
  result = String(setWorldPosition(child, { x: 1, y: 2, z: 3 }));
  expected = "false";
};

export const solidBase = () => {
  tested = true;
  const orientation = { x: 0, y: 0, z: 0.6, w: 0.8 };
  const base = { orientation, scale: { x: 1, y: 1, z: 1 } };
  const child = { parent: { orientation, parent: base } };
  result = String(setWorldPosition(child, { x: 1, y: 2, z: 3 }));
  expected = "true";
};

export const moveMatchesFrame = () => !tested || result === expected;
