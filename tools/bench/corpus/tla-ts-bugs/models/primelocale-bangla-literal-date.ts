import { bn } from "./module.js";

let tested = false;
let result = "";
let expected = "";

export const datePattern = () => {
  tested = true;
  result = bn.dateFormat.split("").map(c => c.charCodeAt(0)).join("-");
  expected = "100-100-47-109-109-47-121-121";
};

export const chooseDate = () => {
  tested = true;
  result = bn.chooseDate.split("").map(c => c.charCodeAt(0)).join("-");
  expected = "2468-2494-2480-2495-2454-32-2472-2495-2480-2509-2476-2494-2458-2472-32-2453-2480-2497-2472";
};

export const dateOptionsMatch = () => !tested || result === expected;
