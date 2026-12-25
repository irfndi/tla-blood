import ahavercos from "./module.js";

let tested = false;
let result = "";
let expected = "";

export const closestReading = () => {
  tested = true;
  result = String(ahavercos(0.9999999999999999));
  expected = "2.1073424255447017e-8";
};

export const nextReading = () => {
  tested = true;
  result = String(ahavercos(0.9999999999999998));
  expected = "2.9802322387695312e-8";
};

export const angleMatchesReading = () => !tested || result === expected;
