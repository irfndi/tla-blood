import { geoPath } from "./module.js";

let tested = false;
let drawn = "";

export const drawRadiusThenDigits = () => {
  tested = true;
  drawn = geoPath().pointRadius(7).digits(1)({ type: "Point", coordinates: [1.25, 2.75] });
};

export const drawDigitsThenRadius = () => {
  tested = true;
  drawn = geoPath().digits(1).pointRadius(7)({ type: "Point", coordinates: [1.25, 2.75] });
};

export const pointKeepsRadius = () => !tested || drawn === "M1.3,2.8m0,7a7,7 0 1,1 0,-14a7,7 0 1,1 0,14z";