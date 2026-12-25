import moment from "./module.js";

let tested = false;
let result = "";
let expected = "";

export const shortMonth = () => {
  tested = true;
  result = moment.utc([2024, 0, 31]).add(1, "M").format("YYYY-MM-DD HH:mm");
  expected = "2024-02-29 00:00";
};

export const longMonth = () => {
  tested = true;
  result = moment.utc([2024, 0, 31]).add(1, "month").format("YYYY-MM-DD HH:mm");
  expected = "2024-02-29 00:00";
};

export const minute = () => {
  tested = true;
  result = moment.utc([2024, 0, 31]).add(1, "m").format("YYYY-MM-DD HH:mm");
  expected = "2024-01-31 00:01";
};

export const matchesUnit = () => !tested || result === expected;
