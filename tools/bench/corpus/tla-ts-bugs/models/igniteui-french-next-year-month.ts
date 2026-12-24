import { CalendarResourceStringsFR } from "./module.js";

let tested = false;
let result = "";
let expected = "";

export const nextYear = () => {
  tested = true;
  result = CalendarResourceStringsFR.calendar_next_year;
  expected = "year";
};

export const nextMonth = () => {
  tested = true;
  result = CalendarResourceStringsFR.calendar_next_month;
  expected = "month";
};

export const navigationUsesRequestedUnit = () => !tested || result === (expected === "year" ? "Année suivante" : "Mois suivant");
