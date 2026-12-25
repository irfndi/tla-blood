import spacetime from "./module.js";

let tested = false;
let result = "";
let expected = "";

export const gapWeek = () => {
  tested = true;
  result = spacetime(1820232000000, "America/Santiago", {weekStart: 0}).endOf("week").iso();
  expected = "2027-09-11T23:59:59.999-03:00";
};

export const priorWeek = () => {
  tested = true;
  result = spacetime(1820059200000, "America/Santiago", {weekStart: 0}).endOf("week").iso();
  expected = "2027-09-04T23:59:59.999-04:00";
};

export const endsOnSaturday = () => !tested || result === expected;
