import { directionalMean } from "./module.js";

let tested = false;
let wanted = 0;
let bearing = 0;

const lineTo = (x, y) => ({
  type: "FeatureCollection",
  features: [{ type: "Feature", properties: {}, geometry: { type: "LineString", coordinates: [[0, 0], [x, y]] } }],
});

export const meanOfWestboundLine = () => {
  tested = true;
  wanted = -90;
  bearing = Math.round(directionalMean(lineTo(-1, 0), { planar: true }).properties.bearingAngle);
};

export const meanOfEastboundLine = () => {
  tested = true;
  wanted = 90;
  bearing = Math.round(directionalMean(lineTo(1, 0), { planar: true }).properties.bearingAngle);
};

export const meanFollowsTheLine = () => !tested || bearing === wanted;
