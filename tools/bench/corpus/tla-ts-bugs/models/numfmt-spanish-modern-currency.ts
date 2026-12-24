import { getFormatFromId } from "./module.js";

const codes = (text: string) => text.split("").map(ch => ch.charCodeAt(0)).join(",");

let tested = false;
let result = "";
let expected = "";

export const modernSpanish = () => {
  tested = true;
  result = codes(getFormatFromId(5, 3082));
  expected = codes("#,##0 €;-#,##0 €");
};

export const spanishTag = () => {
  tested = true;
  result = codes(getFormatFromId(5, "es-ES"));
  expected = codes("#,##0 €;-#,##0 €");
};

export const currencyPattern = () => !tested || result === expected;
