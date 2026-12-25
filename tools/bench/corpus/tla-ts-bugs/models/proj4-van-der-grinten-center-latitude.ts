import proj4 from "./module.js";

let tested = false;
let result = "";
let expected = "";

export const mapCenter = () => {
  tested = true;
  result = String(Math.round(proj4("+proj=vandg +R=6371000 +lon_0=0 +x_0=0 +y_0=0 +units=m +no_defs").inverse([0, 0])[1]));
  expected = "0";
};

export const northernMarker = () => {
  tested = true;
  result = String(Math.round(proj4("+proj=vandg +R=6371000 +lon_0=0 +x_0=0 +y_0=0 +units=m +no_defs").inverse([0, 5363026.34343254])[1]));
  expected = "45";
};

export const latitudeMatchesMarker = () => !tested || result === expected;
