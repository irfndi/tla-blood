import { LngLatBounds } from "./module.js";

let tested = false;
let result = "";
let expected = "";

function extend(corners: any) {
  try {
    return JSON.stringify(new LngLatBounds().extend(corners).toArray());
  } catch (error) {
    return error.name;
  }
}

export const objectCorners = () => {
  tested = true;
  result = extend([{ lng: -75, lat: 38 }, { lng: -73, lat: 40 }]);
  expected = "[[-75,38],[-73,40]]";
};

export const arrayCorners = () => {
  tested = true;
  result = extend([[-75, 38], [-73, 40]]);
  expected = "[[-75,38],[-73,40]]";
};

export const includesCorners = () => !tested || result === expected;
