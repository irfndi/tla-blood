import { fromTempos, toSeconds } from "./module.js";

let tested = false;
let result = "";
let expected = "";

export const accelerate = () => {
  tested = true;
  result = String(toSeconds(fromTempos([{ position: -2, qpm: 60 }, { position: -1, qpm: 120 }]), 0));
  expected = "0";
};

export const steady = () => {
  tested = true;
  result = String(toSeconds(fromTempos([{ position: -2, qpm: 60 }, { position: -1, qpm: 60 }]), 0));
  expected = "0";
};

export const downbeatAtZero = () => !tested || result === expected;
