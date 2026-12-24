import bigDecimal from "./module.js";

let tested = false;
let exact = "";
let tie = "";
let cents = "";
let didRoundToCents = false;

export const roundToHundreds = () => {
  tested = true;
  exact = bigDecimal.round("600", -2, bigDecimal.RoundingModes.UP);
  tie = bigDecimal.round("250", -2);
};

export const roundToCents = () => {
  didRoundToCents = true;
  cents = bigDecimal.round("1234.5678", 2);
};

export const roundsIntegerToNearestMultiple = () =>
  (!tested || (exact === "600" && tie === "200")) && (!didRoundToCents || cents === "1234.57");
