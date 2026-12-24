import LatLon from "./package/latlon-spherical.js";

let tested = false;
let longitude = 0;

export const midpointEastward = () => {
  tested = true;
  longitude = Math.round(new LatLon(10, 170).rhumbMidpointTo(new LatLon(20, -170)).lon);
};

export const midpointWestward = () => {
  tested = true;
  longitude = Math.round(new LatLon(20, -170).rhumbMidpointTo(new LatLon(10, 170)).lon);
};

export const midpointLiesHalfway = () => !tested || longitude === 180;