import parserModule from "./package/build-cjs/parser/cssParser.js";
import navigationModule from "./package/build-cjs/services/cssNavigation.js";
import types from "./package/build-cjs/cssLanguageTypes.js";

let percent = "";
let number = "";
let didCheckPercentChroma = false;
let didCheckNumberChroma = false;

const parser = new parserModule.Parser();
const navigation = new navigationModule.CSSNavigation(undefined, false);

const getFirstColor = (css: string) => {
  const document = types.TextDocument.create("file:///site/main.css", "css", 0, css);
  const found = navigation.findDocumentColors(document, parser.parseStylesheet(document));
  if (found.length === 0) return "none";
  const color = found[0].color;
  return `${Math.round(color.red * 255)} ${Math.round(color.green * 255)} ${Math.round(color.blue * 255)}`;
};

export const checkPercentChroma = () => {
  didCheckPercentChroma = true;
  percent = getFirstColor("a { color: lch(50% 50% 40) }");
};

export const checkNumberChroma = () => {
  didCheckNumberChroma = true;
  number = getFirstColor("a { color: lch(50% 75 40) }");
};

export const chromaPercentIsOf150 = () =>
  (!didCheckPercentChroma || percent === "215 65 39") &&
  (!didCheckNumberChroma || number === "215 65 39");
