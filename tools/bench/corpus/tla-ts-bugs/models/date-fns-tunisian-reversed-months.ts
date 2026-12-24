import { localize } from "./module.js";

let tested = false;
let result = "";
let expected = "";

export const january = () => {
  tested = true;
  result = localize.month(0, { width: "narrow" }).split("").map((letter) => letter.charCodeAt(0)).join(",");
  expected = "1580";
};

export const june = () => {
  tested = true;
  result = localize.month(5, { width: "narrow" }).split("").map((letter) => letter.charCodeAt(0)).join(",");
  expected = "1580";
};

export const monthInitial = () => !tested || result === expected;
