import A1 from "./module.js";

let tested = false;
let result = "";
let expected = "";

export const lowercaseEnd = () => {
  tested = true;
  result = new A1("B2:C4").setLastCol("f").get();
  expected = "B2:F4";
};

export const uppercaseEnd = () => {
  tested = true;
  result = new A1("B2:C4").setLastCol("F").get();
  expected = "B2:F4";
};

export const lastColumnIsF = () => !tested || result === expected;
