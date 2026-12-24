import { distanceWeight } from "./module.js";

let tested = false;
let wanted = 0;
let weight = 0;

const place = (coordinates: number[]) => ({ type: "Feature", properties: {}, geometry: { type: "Point", coordinates } });
const pair = { type: "FeatureCollection", features: [place([0, 0]), place([1, 1])] };

export const cubicNormOfDiagonalPair = () => {
  tested = true;
  wanted = 794;
  weight = Math.round(distanceWeight(pair, { p: 3 })[0][1] * 1000);
};

export const euclideanNormOfDiagonalPair = () => {
  tested = true;
  wanted = 707;
  weight = Math.round(distanceWeight(pair, { p: 2 })[0][1] * 1000);
};

export const weightIsInverseMinkowskiDistance = () => !tested || weight === wanted;
