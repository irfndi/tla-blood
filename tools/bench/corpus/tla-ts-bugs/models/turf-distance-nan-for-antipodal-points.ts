import { distance } from "./module.js";

let tested = false;
let wanted = "";
let km = "";

export const distanceToAntipode = () => {
  tested = true;
  wanted = "20015";
  km = String(Math.round(distance([10, 58], [-170, -58])));
};

export const distanceInMiles = () => {
  tested = true;
  wanted = "60";
  km = String(Math.round(distance([-75.343, 39.984], [-75.534, 39.123], { units: "miles" })));
};

export const distanceIsANumber = () => !tested || km === wanted;
