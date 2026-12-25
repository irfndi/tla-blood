import { da } from "./module.js";

const units = (label: string) => label.split("").map(c => c.charCodeAt(0)).join(",");

let tested = false;
let result = "";
let expected = "";

export const seconds = () => {
  tested = true;
  result = units(da.aiassistview["unit.seconds"]);
  expected = units("{value} s");
};

export const milliseconds = () => {
  tested = true;
  result = units(da.aiassistview["unit.milliseconds"]);
  expected = units("{value} ms");
};

export const durationCarriesValue = () => !tested || result === expected;
