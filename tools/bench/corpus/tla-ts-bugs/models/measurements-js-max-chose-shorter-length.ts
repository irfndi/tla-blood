import { Length, LengthUnit } from "./module.js";

let tested = false;
let result = "";
let expected = "";

export const numberAndUnit = () => {
  tested = true;
  result = String(new Length(2, LengthUnit.METRE).max(300, LengthUnit.CENTIMETRE).metres);
  expected = "3";
};

export const lengthObject = () => {
  tested = true;
  result = String(new Length(2, LengthUnit.METRE).max(new Length(300, LengthUnit.CENTIMETRE)).metres);
  expected = "3";
};

export const maximumInMetres = () => !tested || result === expected;
