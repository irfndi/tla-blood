import { createVector, isBetweenVectors } from "./module.js";

let tested = false;
let result = "";
let expected = "";

const check = (length: number) => {
  const origin = { x: 0, y: 0 };
  const t = createVector(origin, { x: length, y: 0 });
  const a = createVector(origin, { x: 1, y: 0 });
  const b = createVector(origin, { x: 0, y: -1 });
  tested = true;
  result = String(isBetweenVectors(t, a, b));
  expected = "true";
};

export const longerVector = () => check(2);
export const unitVector = () => check(1);

export const outsideSector = () => {
  const n = 134217728;
  const origin = { x: 0, y: 0 };
  const t = createVector(origin, { x: n, y: n - 1 });
  const a = createVector(origin, { x: n + 1, y: n });
  const b = createVector(origin, { x: 1, y: 0 });
  tested = true;
  result = String(isBetweenVectors(t, a, b));
  expected = "false";
};

export const includesStartingRay = () => !tested || result === expected;
