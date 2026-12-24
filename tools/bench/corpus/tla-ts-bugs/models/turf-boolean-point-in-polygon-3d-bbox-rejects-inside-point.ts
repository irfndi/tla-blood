import { booleanPointInPolygon } from "./module.js";

let tested = false;
let answer = "";

const parcel = (bbox: number[]) => ({
  type: "Feature",
  bbox,
  properties: {},
  geometry: {
    type: "Polygon",
    coordinates: [[[10, 40, 0], [20, 40, 100], [20, 50, 100], [10, 50, 0], [10, 40, 0]]],
  },
});

export const pointInPolygonWithBoxOfSix = () => {
  tested = true;
  answer = String(booleanPointInPolygon([15, 45], parcel([10, 40, 0, 20, 50, 100])));
};

export const pointInPolygonWithBoxOfFour = () => {
  tested = true;
  answer = String(booleanPointInPolygon([15, 45], parcel([10, 40, 20, 50])));
};

export const bboxDoesNotHideInsidePoint = () => !tested || answer === "true";
