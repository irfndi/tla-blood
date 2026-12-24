import { permutationsWithoutRep } from "./module.js";

let tested = false;
let result = "";
let expected = "";

export const gallery = () => {
  tested = true;
  result = String(permutationsWithoutRep(200, 2));
  expected = "39800";
};

export const smallAlbum = () => {
  tested = true;
  result = String(permutationsWithoutRep(5, 2));
  expected = "20";
};

export const orderedPairCount = () => !tested || result === expected;
