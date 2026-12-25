import vi from "./module.js";

let tested = false;
let result = "";
let expected = "";

export const startTime = () => {
  tested = true;
  result = vi.i.datepicker.startTime.split("").map(c => c.charCodeAt(0)).join("-");
  expected = "71-105-7901-32-98-7855-116-32-273-7847-117";
};

export const endTime = () => {
  tested = true;
  result = vi.i.datepicker.endTime.split("").map(c => c.charCodeAt(0)).join("-");
  expected = "71-105-7901-32-107-7871-116-32-116-104-250-99";
};

export const selectDate = () => {
  tested = true;
  result = vi.i.datepicker.selectDate.split("").map(c => c.charCodeAt(0)).join("-");
  expected = "67-104-7885-110-32-110-103-224-121";
};

export const labelMatchesField = () => !tested || result === expected;
