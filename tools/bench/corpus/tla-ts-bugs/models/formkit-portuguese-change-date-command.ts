import { pt } from "./module.js";

let tested = false;
let result = "";
let expected = "";

export const changeDate = () => {
  tested = true;
  result = pt.ui.changeDate.split("").map(c => c.charCodeAt(0)).join("-");
  expected = "65-108-116-101-114-101-32-97-32-100-97-116-97";
};

export const chooseDate = () => {
  tested = true;
  result = pt.ui.chooseDate.split("").map(c => c.charCodeAt(0)).join("-");
  expected = "69-115-99-111-108-104-97-32-97-32-100-97-116-97";
};

export const labelMatchesCommand = () => !tested || result === expected;
