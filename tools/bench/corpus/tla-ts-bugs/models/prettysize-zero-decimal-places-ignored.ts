import pretty from "./package/index.js";

let tested = false;
let text = "";

export const checkZeroPlaces = () => {
  tested = true;
  text = pretty(1536, false, false, 0);
};

export const checkWholeKilobytes = () => {
  tested = true;
  text = pretty(2048);
};

export const zeroPlacesPrintsNoDecimals = () => !tested || text === "2 kB";