import numeral from "./package/numeral.js";

let label = "";
let expected = "";

export const display = (tenths: 594 | 595 | 35995) => {
  const seconds = tenths / 10;
  label = numeral(seconds).format("00:00:00");
  expected = numeral(Math.round(seconds)).format("00:00:00");
};

export const sameClock = () => label === expected;