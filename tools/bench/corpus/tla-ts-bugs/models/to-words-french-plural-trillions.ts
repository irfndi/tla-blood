import { toWords } from "./module.js";

let tested = false;
let result = "";
let expected = "";

export const fiveTrillions = () => {
  tested = true;
  result = toWords("5000000037000000000");
  expected = "Cinq Trillions Trente-Sept Milliards";
};

export const oneTrillion = () => {
  tested = true;
  result = toWords("1000000000000000000");
  expected = "Un Trillion";
};

export const scaleAgreesWithCount = () => !tested || result === expected;
