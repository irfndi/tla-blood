import runPace from "./module.js";

let tested = false;
let result = "";
let expected = "";

export const uppercaseMiles = () => {
  tested = true;
  result = runPace.calculatePace({ time: "6:00", length: "1MI", speed: true });
  expected = "10 mph";
};

export const lowercaseMiles = () => {
  tested = true;
  result = runPace.calculatePace({ time: "6:00", length: "1mi", speed: true });
  expected = "10 mph";
};

export const speedUsesMiles = () => !tested || result === expected;
