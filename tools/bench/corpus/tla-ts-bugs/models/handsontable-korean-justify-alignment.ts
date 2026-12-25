import koKR from "./module.js";

const units = (text: string) => text.split("").map((c) => c.charCodeAt(0)).join(",");
let tested = false;
let result = "";
let expected = "";

export const justifyText = () => {
  tested = true;
  result = units(koKR["ContextMenu:items.align.justify"]);
  expected = "50577,51901,32,47582,52644";
};

export const autoPageSize = () => {
  tested = true;
  result = units(koKR["Pagination:.pageSize.auto"]);
  expected = "51088,46041";
};

export const labelMatchesCommand = () => !tested || result === expected;
