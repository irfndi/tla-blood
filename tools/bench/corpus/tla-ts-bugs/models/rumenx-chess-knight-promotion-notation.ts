import { Game } from "./module.js";

let tested = false;
let result = "";
let expected = "";

export const promoteKnight = () => {
  const game = new Game();
  game.loadFen("7k/1P6/8/8/8/8/8/4K3 w - - 0 45");
  tested = true;
  result = game.move({ from: "b7", to: "b8", promotion: "knight" }).san;
  expected = "b8=N";
};

export const promoteQueen = () => {
  const game = new Game();
  game.loadFen("7k/1P6/8/8/8/8/8/4K3 w - - 0 45");
  tested = true;
  result = game.move({ from: "b7", to: "b8", promotion: "queen" }).san;
  expected = "b8=Q+";
};

export const notationMatchesPromotion = () => !tested || result === expected;
