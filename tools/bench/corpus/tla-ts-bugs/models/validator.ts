import isFloat from "./module.js";

let localeUsed = "";
let isAccepted = true;

export const read = (locale: "en-US" | "de-DE" | "ar-JO") => {
  localeUsed = locale;
  const sample = { "en-US": "1.5", "de-DE": "1,5", "ar-JO": "1٫5" }[locale];
  isAccepted = isFloat(sample, { locale, min: 1.5, max: 1.5 });
};

export const includesOneAndAHalf = () => isAccepted;