import { pointToTile, tileToBBOX } from "./module.js";

let tested = false;
let tile = "";

export const tileAtNorthEdgeOfWorld = () => {
  tested = true;
  const north = tileToBBOX([0, 0, 0])[3];
  tile = pointToTile(0, north, 5).join(",");
};

export const tileNearNorthEdge = () => {
  tested = true;
  tile = pointToTile(0, 85, 5).join(",");
};

export const rowIsInsideGrid = () => !tested || tile === "16,0,5";
