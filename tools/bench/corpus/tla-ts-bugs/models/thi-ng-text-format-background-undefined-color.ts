import { defFormat, FMT_HTML_INLINE_CSS, BG_RED, FG_BLACK } from "./module.js";

let tested = false;
let result = "";
let expected = "";

export const backgroundOnly = () => {
  tested = true;
  result = defFormat(FMT_HTML_INLINE_CSS, BG_RED)("Due");
  expected = "<span style=\"background:#a00;\">Due</span>";
};

export const bothColors = () => {
  tested = true;
  result = defFormat(FMT_HTML_INLINE_CSS, FG_BLACK | BG_RED)("Due");
  expected = "<span style=\"color:#000;background:#a00;\">Due</span>";
};

export const stylesMatchCode = () => !tested || result === expected;
