import naturalCmp from "./package/naturalCmp.js";

let tested = false;
let forward = 0;
let backward = 0;

export const checkLeadingZero = () => {
  tested = true;
  forward = naturalCmp("a1", "a01");
  backward = naturalCmp("a01", "a1");
};

export const checkDifferentNumbers = () => {
  tested = true;
  forward = naturalCmp("a1", "a2");
  backward = naturalCmp("a2", "a1");
};

export const givesOppositeSigns = () => !tested || (forward === -backward && forward !== 0);
