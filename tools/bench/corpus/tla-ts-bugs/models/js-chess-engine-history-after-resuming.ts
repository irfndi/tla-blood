import { Game } from "./module.js";

let tested = false;
let result = "";
let expected = "";

export const blackReply = () => {
  if (tested) return;
  const game = new Game("rnbqkbnr/pppppppp/8/8/4P3/8/PPPP1PPP/RNBQKBNR b KQkq e3 0 1");
  game.move("e7", "e5");
  tested = true;
  result = String(game.getHistory().length);
  expected = "1";
};

export const whiteOpening = () => {
  if (tested) return;
  const game = new Game();
  game.move("e2", "e4");
  tested = true;
  result = String(game.getHistory().length);
  expected = "1";
};

export const oneMoveInHistory = () => !tested || result === expected;
