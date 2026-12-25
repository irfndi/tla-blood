import Color from "./module.js";

let tested = false;
let result = "";
let expected = "";

function sample(explicit: boolean) {
  const red = new Color("srgb", [1, 0, 0]);
  const blue = new Color("srgb", [0, 0, 1]);
  const range = red.range(blue, { space: "srgb" });
  try {
    const steps = explicit ? Color.steps(range, {}) : Color.steps(range);
    return steps.map(c => c.coords.join(",")).join("|");
  } catch (error) {
    return error.name;
  }
}

export const defaultSteps = () => {
  tested = true;
  result = sample(false);
  expected = "1,0,0|0,0,1";
};

export const explicitOptions = () => {
  tested = true;
  result = sample(true);
  expected = "1,0,0|0,0,1";
};

export const keepsEndpoints = () => !tested || result === expected;
