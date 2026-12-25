import { parseRomanNumeral, formatRomanNumeral, tryParseRomanNumeral } from "./module.js";

let tested = false;
let result = "";
let expected = "";

export const readSavedChord = () => {
  tested = true;
  result = String(tryParseRomanNumeral(formatRomanNumeral(parseRomanNumeral("ii69/V")))?.symbol ?? null);
  expected = "ii6/9/V";
};

export const readAlias = () => {
  tested = true;
  result = String(tryParseRomanNumeral("ii69/V")?.symbol ?? null);
  expected = "ii6/9/V";
};

export const keepsChordSymbol = () => !tested || result === expected;
