import { stringifyA1Ref } from "./module.js";

let tested = false;
let result = "";
let expected = "";

export const lockedCell = () => {
  tested = true;
  result = stringifyA1Ref({ range: { top: 1, left: 1, $top: true, $left: true } });
  expected = "$B$2";
};

export const expandingRange = () => {
  tested = true;
  result = stringifyA1Ref({ range: { top: 1, left: 1, $top: true, $left: true, bottom: 1, right: 1 } });
  expected = "$B$2:B2";
};

export const referenceMatchesBounds = () => !tested || result === expected;
