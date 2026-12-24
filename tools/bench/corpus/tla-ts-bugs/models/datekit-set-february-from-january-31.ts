import { DateKit } from "./module.js";

let tested = false;
let result = "";
let expected = "";

export const fromJanuaryEnd = () => {
  tested = true;
  result = new DateKit("2024-01-31").set({ month: 1, date: 29 }).toISOString();
  expected = "2024-02-29T00:00:00.000Z";
};

export const fromJanuary28 = () => {
  tested = true;
  result = new DateKit("2024-01-28").set({ month: 1, date: 29 }).toISOString();
  expected = "2024-02-29T00:00:00.000Z";
};

export const appointmentMatchesRequest = () => !tested || result === expected;
