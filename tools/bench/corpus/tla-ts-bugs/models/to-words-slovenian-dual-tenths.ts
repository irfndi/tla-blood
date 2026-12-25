import { toWords } from "./module.js";

let tested = false;
let result = "";
let expected = "";

export const twoTenths = () => {
  tested = true;
  result = toWords(2.2, { decimalStyle: "fraction" });
  expected = "Dve In Dve Desetinki";
};

export const threeTenths = () => {
  tested = true;
  result = toWords(2.3, { decimalStyle: "fraction" });
  expected = "Dve In Tri Desetinke";
};

export const denominatorAgrees = () => !tested || result === expected;
