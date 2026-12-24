import { ka } from "./module.js";

let tested = false;
let result = "";
let expected = "";

export const showAfternoon = () => {
  tested = true;
  result = ka.localize.dayPeriod("afternoon", { width: "wide", context: "standalone" }).split("").map(c => c.charCodeAt(0)).join(",");
  expected = "4316,4304,4328,4323,4304,4307,4326,4308,4309,4312";
};

export const showEvening = () => {
  tested = true;
  result = ka.localize.dayPeriod("evening", { width: "wide", context: "standalone" }).split("").map(c => c.charCodeAt(0)).join(",");
  expected = "4321,4304,4326,4304,4315,4317";
};

export const labelMatchesPeriod = () => !tested || result === expected;
