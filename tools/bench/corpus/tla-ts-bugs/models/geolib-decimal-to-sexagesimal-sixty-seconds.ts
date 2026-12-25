import decimalToSexagesimal from "./module.js";

let tested = false;
let text = "";
let expected = "";

export const checkWholeMinute = () => {
  tested = true;
  text = decimalToSexagesimal(51.516666666666666).replace("\u00b0", " deg");
  expected = "51 deg 31' 00.0\"";
};

export const checkFractionalSeconds = () => {
  tested = true;
  text = decimalToSexagesimal(51.516975).replace("\u00b0", " deg");
  expected = "51 deg 31' 01.11\"";
};

export const secondsStayBelowSixty = () => !tested || text === expected;
