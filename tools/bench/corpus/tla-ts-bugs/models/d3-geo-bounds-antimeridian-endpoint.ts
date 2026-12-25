import { geoBounds } from "./module.js";

let tested = false;
let box = "";

export const boundTrack = (hasAntimeridianVertices: boolean) => {
  if (tested) return;
  tested = true;
  const track = hasAntimeridianVertices
    ? [[179, 0], [180, 0], [-180, 0], [-179, 0]]
    : [[179, 0], [179.5, 0], [-179.5, 0], [-179, 0]];
  box = geoBounds({ type: "LineString", coordinates: track }).join(" ");
};

export const boxIsTwoDegreesWide = () => !tested || box === "179,0 -179,0";