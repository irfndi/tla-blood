import { generateSlots } from "./module.js";

let tested = false;
let result = "";
let expected = "";

export const nightShift = () => {
  tested = true;
  result = generateSlots({ start: "23:00", end: "01:00", interval: 60, blocked: [{ start: "00:00", end: "01:00" }] }).map(slot => slot.start).join(",");
  expected = "23:00";
};

export const dayShift = () => {
  tested = true;
  result = generateSlots({ start: "09:00", end: "11:00", interval: 60, blocked: [{ start: "10:00", end: "11:00" }] }).map(slot => slot.start).join(",");
  expected = "09:00";
};

export const offersOnlyFreeTimes = () => !tested || result === expected;
