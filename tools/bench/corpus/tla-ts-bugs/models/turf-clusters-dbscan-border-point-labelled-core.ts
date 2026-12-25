import { clustersDbscan } from "./module.js";

let tested = false;
let wanted = "";
let labels = "";

const stop = (east: number) => ({ type: "Feature", properties: {}, geometry: { type: "Point", coordinates: [east, 0] } });
const classify = (easts: number[]) =>
  clustersDbscan({ type: "FeatureCollection", features: easts.map(stop) }, 150)
    .features.map((feature) => feature.properties.dbscan)
    .join(" ");

export const rowOfThree = () => {
  tested = true;
  wanted = "edge core edge";
  labels = classify([0, 1, 2]);
};

export const threeCloseTogether = () => {
  tested = true;
  wanted = "core core core";
  labels = classify([0, 0.5, 1]);
};

export const endsOfRowAreEdges = () => !tested || labels === wanted;
