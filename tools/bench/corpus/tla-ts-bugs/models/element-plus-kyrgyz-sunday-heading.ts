import ky from "./module.js";

let tested = false;
let result = "";
let expected = "";

export const sunday = () => {
  tested = true;
  result = ky.el.datepicker.weeks.sun.split("").map((letter) => letter.charCodeAt(0)).join(",");
  expected = "1078,1077,1082,1096,1077,1084,1073,1080";
};

export const monday = () => {
  tested = true;
  result = ky.el.datepicker.weeks.mon.split("").map((letter) => letter.charCodeAt(0)).join(",");
  expected = "1076,1199,1081,1096,1257,1084,1073,1199";
};

export const headingMatchesDay = () => !tested || result === expected;
