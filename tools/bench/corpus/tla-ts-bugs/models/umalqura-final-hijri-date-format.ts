import uq from "./module.js";

let tested = false;
let result = "";
let expected = "";

export const lastDate = () => {
  tested = true;
  try {
    result = uq.max.format("dd/MM/yyyy");
  } catch (error) {
    result = error.name;
  }
  expected = "30/12/1500";
};

export const previousSaturday = () => {
  tested = true;
  result = uq(1500, 12, 27).format("dd/MM/yyyy");
  expected = "27/12/1500";
};

export const formatMatchesDate = () => !tested || result === expected;
