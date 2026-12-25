import pt from "./module.js";

const units = (label: string) => label.split("").map((letter) => letter.charCodeAt(0)).join(",");

let tested = false;
let result = "";
let expected = "";

export const mayCell = () => {
  tested = true;
  result = pt.vxe.input.date.months.m4;
  expected = "Maio";
};

export const mayHeading = () => {
  tested = true;
  result = pt.vxe.input.date.m5;
  expected = "Maio";
};

export const marchCell = () => {
  tested = true;
  result = units(pt.vxe.input.date.months.m2);
  expected = units("Março");
};

export const juneCell = () => {
  tested = true;
  result = pt.vxe.input.date.months.m5;
  expected = "Junho";
};

export const monthNamesMatch = () => !tested || result === expected;
