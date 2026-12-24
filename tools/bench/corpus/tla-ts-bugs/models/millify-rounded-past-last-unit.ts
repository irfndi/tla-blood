import { millify } from "./module.js";

let tested = false;
let rounded = "";
let below = "";
let didCheckBelowRounding = false;

export const checkLastUnit = () => {
  tested = true;
  rounded = millify(999999, { units: ["", "K"], locales: "en-US" });
};

export const checkBelowRounding = () => {
  didCheckBelowRounding = true;
  below = millify(999949, { units: ["", "K"], locales: "en-US" });
};

export const valueKeepsMagnitude = () =>
  (!tested || rounded === "999999") && (!didCheckBelowRounding || below === "999.9K");
