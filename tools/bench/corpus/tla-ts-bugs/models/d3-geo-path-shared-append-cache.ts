import { geoPath } from "./module.js";

let tested = false;
let drawn = "";

const drawLine = (reuse: boolean) => {
  tested = true;
  const coarse = geoPath().digits(1);
  const fine = geoPath();
  coarse({ type: "Point", coordinates: [1 / 3, 2 / 3] });
  const path = reuse ? fine : geoPath();
  drawn = path({ type: "LineString", coordinates: [[1 / 3, 2 / 3], [4 / 3, 5 / 3]] });
};

export const drawLineAfterCoarsePoint = () => {
  drawLine(false);
};

export const drawLineWithExistingGenerator = () => {
  drawLine(true);
};

export const lineHasThreeDigits = () => !tested || drawn === "M0.333,0.667L1.333,1.667";
