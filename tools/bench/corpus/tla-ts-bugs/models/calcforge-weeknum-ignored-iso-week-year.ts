import { Workbook } from "./module.js";

let tested = false;
let result = "";
let expected = "";

export const isoWeek = () => {
  const sheet = new Workbook().sheet("Sheet1");
  sheet.setFormula("A1", "WEEKNUM(DATE(2021,1,1),21)");
  tested = true;
  result = String(sheet.getNumber("A1"));
  expected = "53";
};

export const calendarWeek = () => {
  const sheet = new Workbook().sheet("Sheet1");
  sheet.setFormula("A1", "WEEKNUM(DATE(2021,1,1),2)");
  tested = true;
  result = String(sheet.getNumber("A1"));
  expected = "1";
};

export const weekMatchesSystem = () => !tested || result === expected;
