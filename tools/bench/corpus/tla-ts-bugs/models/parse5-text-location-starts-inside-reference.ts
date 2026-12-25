import { parseFragment } from "./module.js";

let tested = false;
let source = "";

const getTextSource = (html: string) => {
  const fragment = parseFragment(html, { sourceCodeLocationInfo: true });
  const location = fragment.childNodes[0].childNodes[0].sourceCodeLocation;
  return html.slice(location.startOffset, location.endOffset);
};

export const checkPreStartingWithReference = () => {
  tested = true;
  source = getTextSource("<pre>\n&lt;b&gt;</pre>");
};

export const checkParagraphStartingWithReference = () => {
  tested = true;
  source = getTextSource("<p>&lt;b&gt;</p>");
};

export const textLocationCoversReference = () => !tested || source === "&lt;b&gt;";
