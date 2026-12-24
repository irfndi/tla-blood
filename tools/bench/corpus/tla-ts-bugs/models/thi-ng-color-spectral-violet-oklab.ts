import { oklab, oklabXyzD65, wavelengthXyz } from "./module.js";

let tested = false;
let result = "";
let expected = "";

export const roundTripViolet = () => {
  tested = true;
  const lab = oklab(wavelengthXyz(null, 390));
  result = String(Math.round(oklabXyzD65([], lab)[2] * 1000000));
  expected = "20565";
};

export const originalViolet = () => {
  tested = true;
  result = String(Math.round(wavelengthXyz(null, 390)[2] * 1000000));
  expected = "20565";
};

export const violetKeepsZ = () => !tested || result === expected;
