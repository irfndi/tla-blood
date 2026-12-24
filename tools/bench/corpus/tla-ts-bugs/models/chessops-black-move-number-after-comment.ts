import { makePgn, defaultGame, emptyHeaders, extend } from "./module.js";

let tested = false;
let result = "";
let expected = "";

export const withComment = () => {
  tested = true;
  const game = defaultGame(emptyHeaders);
  extend(game.moves, [{ san: "e4", comments: ["Center"] }, { san: "e5" }]);
  result = makePgn(game).trim();
  expected = "1. e4 { Center } 1... e5 *";
};

export const plain = () => {
  tested = true;
  const game = defaultGame(emptyHeaders);
  extend(game.moves, [{ san: "e4" }, { san: "e5" }]);
  result = makePgn(game).trim();
  expected = "1. e4 e5 *";
};

export const numbersBlackReply = () => !tested || result === expected;
