import indefinite from "./package/lib/indefinite.js";

let text = "";
let honored = "";
let didCheckUsed = false;
let didCheckHonored = false;

export const checkUsed = () => {
  didCheckUsed = true;
  text = indefinite("used car");
};

export const checkHonored = () => {
  didCheckHonored = true;
  honored = indefinite("honored guest");
};

export const pastTenseFollowsPresentTense = () =>
  (!didCheckUsed || text === "a used car") &&
  (!didCheckHonored || honored === "an honored guest");