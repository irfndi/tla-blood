import strftime from "./package/strftime.js";

let tested = false;
let text = "";

export const checkDayOfYear = () => {
  tested = true;
  text = strftime.utc()("%j", new Date("2021-01-01T00:00:00Z"));
};

export const checkNoon = () => {
  tested = true;
  text = strftime.utc()("%j", new Date("2021-01-01T12:00:00Z"));
};

export const countsDaysFromOne = () => !tested || text === "001";