import ro from "./module.js";

let tested = false;
let result = "";
let expected = "";

export const keyboardEntry = () => {
  tested = true;
  result = ro.typeInDate.split("").map(c => c.charCodeAt(0)).join("-");
  expected = "84-97-115-116-101-97-122-259-32-100-97-116-97";
};

export const calendarEntry = () => {
  tested = true;
  result = ro.pickDateFromCalendar.split("").map(c => c.charCodeAt(0)).join("-");
  expected = "65-108-101-103-101-32-111-32-100-97-116-259-32-100-105-110-32-99-97-108-101-110-100-97-114";
};

export const labelNamesAction = () => !tested || result === expected;
