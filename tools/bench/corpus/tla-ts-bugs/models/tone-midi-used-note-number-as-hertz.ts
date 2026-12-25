import { Midi } from "./module.js";

let tested = false;
let result = "";
let expected = "";

export const period = () => {
  tested = true;
  result = String(Math.round(Midi(69).toSeconds() * 1000000));
  expected = "2273";
};

export const viaHertz = () => {
  tested = true;
  result = String(Math.round(1000000 / Midi(69).toFrequency()));
  expected = "2273";
};

export const concertAPeriod = () => !tested || result === expected;
