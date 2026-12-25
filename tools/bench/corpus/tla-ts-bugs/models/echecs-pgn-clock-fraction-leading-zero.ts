import { stringify } from "./module.js";

let tested = false;
let result = "";
let expected = "";

function exportMove(clock: number) {
  return stringify({
    meta: {},
    moves: [[1, {
      piece: "pawn",
      to: "e4",
      capture: false,
      castling: false,
      check: false,
      checkmate: false,
      long: false,
      clock,
    }]],
    result: "?",
  }).trim();
}

export const fiftyMillis = () => {
  tested = true;
  result = exportMove(1.05);
  expected = "1. e4 { [%clk 0:00:01.05] } *";
};

export const halfSecond = () => {
  tested = true;
  result = exportMove(1.5);
  expected = "1. e4 { [%clk 0:00:01.5] } *";
};

export const preserveClock = () => !tested || result === expected;
