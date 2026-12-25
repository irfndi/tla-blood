import { slSI } from "./module.js";

const units = (label: string) => label.split("").map((letter) => letter.charCodeAt(0)).join(",");

let tested = false;
let result = "";
let expected = "";

export const nextPeriod = () => {
  tested = true;
  result = slSI["Next period"];
  expected = "Naslednje obdobje";
};

export const previousPeriod = () => {
  tested = true;
  result = units(slSI["Previous period"]);
  expected = units("Prejšnje obdobje");
};

export const oneEvent = () => {
  tested = true;
  result = slSI["+ 1 event"];
  expected = "+ 1 dogodek";
};

export const labelMatchesDestination = () => !tested || result === expected;
