import ar from "./module.js";

const visible = (text) => {
  let output = "";
  for (let i = 0; i < text.length; i++) {
    const code = text.charCodeAt(i);
    output += code < 128 ? text[i] : "[" + code + "]";
  }
  return output;
};

let tested = false;
let result = "";
let expected = "";

export const twelveHour = () => {
  tested = true;
  result = visible(ar.vueform.dateFormats.time12);
  expected = visible("hh:mm a");
};

export const withSeconds = () => {
  tested = true;
  result = visible(ar.vueform.dateFormats.datetimeSeconds12);
  expected = visible("YYYY-MM-DD hh:mm:ss a");
};

export const twentyFourHour = () => {
  tested = true;
  result = visible(ar.vueform.dateFormats.time24);
  expected = visible("HH:mm");
};

export const clockFormatMatchesMode = () => !tested || result === expected;
