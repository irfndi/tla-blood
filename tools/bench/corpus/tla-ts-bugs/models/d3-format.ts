import { formatLocale } from "./module.js";

let text = "";
let expected = "";

export const label = (value: 1000 | 1000000 | 1000000000) => {
  expected = "";
  const format = formatLocale({ nan: "" }).format(".2s");
  format(value);
  text = format(NaN);
};

export const labelUnavailable = () => {
  expected = "N/A";
  const format = formatLocale({ nan: "N/A" }).format(".2s");
  format(1000);
  text = format(NaN);
};

export const leavesGap = () => text === expected;
