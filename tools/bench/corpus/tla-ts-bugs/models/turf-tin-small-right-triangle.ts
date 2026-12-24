import { tin } from "./module.js";

let tested = false;
let result = "";
let expected = "";

function count(step: number) {
  const positions = [[0, 0], [step, 0], [0, step]];
  return tin({
    type: "FeatureCollection",
    features: positions.map(coordinates => ({
      type: "Feature", properties: {},
      geometry: {type: "Point", coordinates}
    }))
  }).features.length;
}

export const survey = () => {
  tested = true;
  result = String(count(0.0000005));
  expected = "1";
};

export const wider = () => {
  tested = true;
  result = String(count(0.000001));
  expected = "1";
};

export const oneFace = () => !tested || result === expected;
