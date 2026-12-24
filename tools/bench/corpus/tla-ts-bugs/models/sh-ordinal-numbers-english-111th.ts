import { OrdinalPipe } from "./module.js";

let tested = false;
let result = "";
let expected = "";

export const place111 = () => {
  tested = true;
  result = new OrdinalPipe().transform(111);
  expected = "111th";
};

export const place101 = () => {
  tested = true;
  result = new OrdinalPipe().transform(101);
  expected = "101st";
};

export const rankMatchesOrdinal = () => !tested || result === expected;
