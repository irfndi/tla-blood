import { outputs } from "./outputs.ts";

let tested = false;
let leaked = true;
let fixed = false;
let controls = true;

export const ToFraction = () => {
  tested = true;
  leaked = outputs.leaked === true;
  fixed = outputs.fixed === true;
  controls = outputs.controls === true;
};

export const roundTripsRepeating = () =>
  !tested || (!leaked && fixed && controls);