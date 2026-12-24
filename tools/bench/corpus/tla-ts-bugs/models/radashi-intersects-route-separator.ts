import { intersects } from "./module.js";

let tested = false;
let result = "";
let expected = "";

export const formatRoute = () => {
  const route = { from: "SEA", to: "LAX" };
  tested = true;
  result = String(intersects([route], [route], (r, sep = "-") => r.from + sep + r.to));
  expected = "true";
};

export const fixedRoute = () => {
  const route = { from: "SEA", to: "LAX" };
  tested = true;
  result = String(intersects([route], [route], r => r.from + "-" + r.to));
  expected = "true";
};

export const sharedRouteFound = () => !tested || result === expected;
