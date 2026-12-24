import { windowFunctions } from "./package/src/op/window-functions.js";
import { windowState } from "./package/src/verbs/window/window-state.js";

let tested = false;
let result = "";
let expected = "";

function shares(peers: number[]) {
  const state = windowState({}, [null, null], false, [], []);
  state.init([0, 1, 2, 3], peers, {}, 0);
  const dist = windowFunctions.cume_dist.create();
  dist.init();
  const values = [];
  for (let i = 0; i < peers.length; i++) {
    state.step(i);
    values.push(dist.value(state));
  }
  return values;
}

export const leadingTie = () => {
  tested = true;
  result = String(shares([0, 0, 1, 2]));
  expected = "0.5,0.5,0.75,1";
};

export const interiorTie = () => {
  tested = true;
  result = String(shares([0, 1, 1, 2]));
  expected = "0.25,0.75,0.75,1";
};

export const cumulativeShares = () => !tested || result === expected;
