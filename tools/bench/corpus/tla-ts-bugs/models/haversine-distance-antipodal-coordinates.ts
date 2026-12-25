import haversine from "./module.js";

let tested = false;
let result = "";
let expected = "";

export const oppositeMarkers = () => {
  tested = true;
  result = String(haversine([105, 12], [-75, -12]));
  expected = String(Math.PI * 6378137);
};

export const equatorialMarkers = () => {
  tested = true;
  result = String(haversine([105, 0], [-75, 0]));
  expected = String(Math.PI * 6378137);
};

export const halfCircumference = () => !tested || result === expected;
