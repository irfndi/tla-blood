import Convert from "./package/lib/ansi_to_html.js";

let html = "";
let expected = "";

export const checkCombinedColor = () => {
  html = new Convert().toHtml("\x1b[1;38;5;208mx\x1b[0m");
  expected = "<b><span style=\"color:#ff8700\">x</span></b>";
};

export const checkLoneColor = () => {
  html = new Convert().toHtml("\x1b[38;5;208mx\x1b[0m");
  expected = "<span style=\"color:#ff8700\">x</span>";
};

export const keepsColorInCombinedSequence = () => html === expected;
