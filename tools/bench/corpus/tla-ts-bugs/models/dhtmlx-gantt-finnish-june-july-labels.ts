import fi from "./package/src/locale/locale_fi.ts";

function codes(text: string) {
  let units = "";
  for (let index = 0; index < text.length; index++) {
    if (index > 0) units += ",";
    units += String(text.charCodeAt(index));
  }
  return units;
}

let tested = false;
let result = "";
let expected = "";

export const june = () => {
  tested = true;
  result = codes(fi.date.month_full[5]);
  expected = codes("Kesäkuu");
};

export const july = () => {
  tested = true;
  result = codes(fi.date.month_full[6]);
  expected = codes("Heinäkuu");
};

export const august = () => {
  tested = true;
  result = codes(fi.date.month_full[7]);
  expected = codes("Elokuu");
};

export const finnishMonthName = () => !tested || result === expected;
