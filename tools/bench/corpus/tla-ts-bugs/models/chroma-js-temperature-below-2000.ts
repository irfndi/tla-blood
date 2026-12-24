import chroma from "./module.js";

let tested = false;
let source = 0;
let estimate = 0;

const roundTrip = (kelvin: number) => {
  tested = true;
  source = kelvin;
  estimate = chroma.temperature(kelvin).temperature();
};

export const checkCandleLight = () => roundTrip(1500);

export const checkWarmWhite = () => roundTrip(3000);

export const estimatesItsOwnTemperature = () => !tested || estimate === source;