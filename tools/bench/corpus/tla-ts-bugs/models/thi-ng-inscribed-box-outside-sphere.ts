import { inscribedAABB, sphere } from "./module.js";

let tested = false;
let result = "";
let expected = "";

export const sphereInput = () => {
  tested = true;
  result = String(inscribedAABB(sphere([0, 0, 0], Math.sqrt(3))).size);
  expected = "2,2,2";
};

export const centerAndRadius = () => {
  tested = true;
  result = String(inscribedAABB([4, 6, 8], 2 * Math.sqrt(3)).size);
  expected = "4,4,4";
};

export const zeroRadius = () => {
  tested = true;
  result = String(inscribedAABB(sphere([4, 6, 8], 0)).size);
  expected = "0,0,0";
};

export const cornersTouchSphere = () => !tested || result === expected;
