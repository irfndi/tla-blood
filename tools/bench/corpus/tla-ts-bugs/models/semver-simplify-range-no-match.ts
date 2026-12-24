import simplifyRange from "./package/ranges/simplify.js";
import satisfies from "./package/functions/satisfies.js";

let tested = false;
let simplified = "";
let matchesSimplified = false;
let matchesOriginal = false;

const simplify = (version: string, range: string) => {
  tested = true;
  simplified = simplifyRange([version], range);
  matchesSimplified = satisfies(version, simplified);
  matchesOriginal = satisfies(version, range);
};

export const checkNoMatch = () => simplify("1.0.0", "2.0.0");

export const checkMatch = () => simplify("2.0.0", "2.0.0");

export const keepsNoMatch = () => !tested || matchesSimplified === matchesOriginal;