import { format } from "./module.js";

let display = "";
let expected = "";

export const show = (milliseconds: 995 | 998 | 999, tenths: boolean) => {
  const time = new Date(milliseconds);
  display = format(time, tenths ? "ss.S" : "ss.SS");
  expected = format(time, "ss.SSS").slice(0, tenths ? 4 : 5);
};

export const showFourHundredths = () => {
  display = format(new Date(40), "ss.SS");
  expected = "00.04";
};

export const keepsDigits = () => display === expected;
