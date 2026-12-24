import { DateTime } from "./module.js";

let tested = false;
let result = "";
let expected = "";

export const chooseUnit = () => {
  const base = DateTime.fromMillis(1704067200000, { zone: "utc", locale: "en-US" });
  const event = DateTime.fromMillis(1704067230000, { zone: "utc", locale: "en-US" });
  tested = true;
  result = event.toRelative({ base, unit: ["hours", "minutes"], round: false });
  expected = "in 0.5 minutes";
};

export const specifyMinutes = () => {
  const base = DateTime.fromMillis(1704067200000, { zone: "utc", locale: "en-US" });
  const event = DateTime.fromMillis(1704067230000, { zone: "utc", locale: "en-US" });
  tested = true;
  result = event.toRelative({ base, unit: "minutes", round: false });
  expected = "in 0.5 minutes";
};

export const halfMinutePreserved = () => !tested || result === expected;
