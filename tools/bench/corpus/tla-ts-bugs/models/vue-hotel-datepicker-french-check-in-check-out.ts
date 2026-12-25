import fr from "./package/src/assets/i18n/fr.js";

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

export const checkIn = () => {
  tested = true;
  result = codes(fr["check-in"]);
  expected = codes("Arrivée");
};

export const checkOut = () => {
  tested = true;
  result = codes(fr["check-out"]);
  expected = codes("Départ");
};

export const night = () => {
  tested = true;
  result = codes(fr.night);
  expected = codes("Nuit");
};

export const labelMatchesBooking = () => !tested || result === expected;
