import Coordinates from "./package/coordinates.js";

let tested = false;
let wanted = 0;
let microdegrees = 0;

export const parsePackedSeconds = () => {
  tested = true;
  wanted = 40123000;
  microdegrees = Math.round(new Coordinates("400722.8N740722.8W").getLatitude() * 1000000);
};

export const parseColonSeconds = () => {
  tested = true;
  wanted = 40418333;
  microdegrees = Math.round(new Coordinates("40:25:6N,74:38:28W").getLatitude() * 1000000);
};

export const keepsFractionalSeconds = () => !tested || microdegrees === wanted;
