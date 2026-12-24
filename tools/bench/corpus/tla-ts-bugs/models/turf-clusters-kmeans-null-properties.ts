import { clustersKmeans } from "./module.js";

let tested = false;
let result = "";
let expected = "";

function measure(mutate: boolean) {
  const points = {
    type: "FeatureCollection",
    features: [
      { type: "Feature", properties: null, geometry: { type: "Point", coordinates: [0, 0] } },
      { type: "Feature", properties: null, geometry: { type: "Point", coordinates: [2, 0] } }
    ]
  };
  try {
    const output = clustersKmeans(points, { numberOfClusters: 1, mutate });
    const props = output.features[0].properties;
    return JSON.stringify([props.cluster, props.centroid]);
  } catch (error) {
    return error.name;
  }
}

export const inPlace = () => {
  tested = true;
  result = measure(true);
  expected = "[0,[1,0]]";
};

export const copyPoints = () => {
  tested = true;
  result = measure(false);
  expected = "[0,[1,0]]";
};

export const hasCentroid = () => !tested || result === expected;
