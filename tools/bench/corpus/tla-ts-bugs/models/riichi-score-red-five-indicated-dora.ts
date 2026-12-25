import { calculate, createGameState, parseTiles } from "./module.js";

let tested = false;
let result = 0;
let expected = 0;

function score(tiles: string) {
  return calculate({
    closedTiles: parseTiles(tiles),
    openMelds: [],
    winningTile: { tile: "5z", from: "west" },
    gameState: createGameState({ doraIndicators: ["4p"], isRiichi: true }),
  }).handInterpretations[0].dora;
}

export const redFive = () => {
  tested = true;
  result = score("234m340p456s678m5z");
  expected = 1;
};

export const plainFive = () => {
  tested = true;
  result = score("234m345p456s678m5z");
  expected = 1;
};

export const countIndicatedFives = () => !tested || result === expected;
