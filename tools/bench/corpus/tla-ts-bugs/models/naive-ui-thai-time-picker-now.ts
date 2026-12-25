import thTH from "./module.js";

let tested = false;
let result = "";
let expected = "";

export const clockAction = () => {
  tested = true;
  result = thTH.TimePicker.now.split("").map((letter) => letter.charCodeAt(0)).join(",");
  expected = "3586,3603,3632,3609,3637,3657";
};

export const calendarDay = () => {
  tested = true;
  result = thTH.DatePicker.today.split("").map((letter) => letter.charCodeAt(0)).join(",");
  expected = "3623,3633,3609,3609,3637,3657";
};

export const labelMatchesTimeUnit = () => !tested || result === expected;
