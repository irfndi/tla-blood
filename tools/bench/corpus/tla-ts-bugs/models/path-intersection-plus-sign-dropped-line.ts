import intersect from "./package/intersect.js";

let tested = false;
let result = -1;

export const signedDistance = () => {
  tested = true;
  result = intersect("M0,20h+40", "M20,0V40", true);
};

export const unsignedDistance = () => {
  tested = true;
  result = intersect("M0,20h40", "M20,0V40", true);
};

export const crossesOnce = () => !tested || result === 1;
