import { contourDensity } from "./module.js";

let tested = false;
let points = 0;

export const ringOfUpperContour = (isDescending: boolean) => {
  tested = true;
  const density = contourDensity().size([16, 16]).cellSize(2).bandwidth(2);
  const contours = density.thresholds(isDescending ? [0.015, 0.005] : [0.005, 0.015])([[8, 8]]);
  const upper = contours[0].value === 0.015 ? contours[0] : contours[1];
  points = upper.coordinates[0][0].length;
};

export const upperContourIsSmallRing = () => !tested || points === 13;