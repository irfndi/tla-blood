import proj4 from "./module.js";

let tested = false;
let result = "";
let expected = "";

export const defaultOrigin = () => {
  tested = true;
  result = proj4("+proj=aea +lat_1=0 +lat_2=30 +ellps=WGS84", [10, 10]).map(value => Math.round(value)).join(",");
  expected = "1063737,1148332";
};

export const explicitOrigin = () => {
  tested = true;
  result = proj4("+proj=aea +lat_1=0 +lat_2=30 +ellps=WGS84 +lat_0=0", [10, 10]).map(value => Math.round(value)).join(",");
  expected = "1063737,1148332";
};

export const markerMatchesGrid = () => !tested || result === expected;
