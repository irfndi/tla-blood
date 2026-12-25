import fn from "./module.js";

let tested = false;
let result = "";
let expected = "";

export const exactBoundary = () => {
  tested = true;
  result = fn(0, 0.27, 0.09).join(",");
  expected = "0,0.09,0.18";
};

export const betweenBoundaries = () => {
  tested = true;
  result = fn(0, 0.25, 0.09).join(",");
  expected = "0,0.09,0.18";
};

export const onlyBandStarts = () => !tested || result === expected;
