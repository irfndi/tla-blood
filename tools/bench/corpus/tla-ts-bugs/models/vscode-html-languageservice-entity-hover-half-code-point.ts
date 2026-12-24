import hover from "./module.js";
import parser from "./package/build-cjs/parser/htmlParser.js";
import facts from "./package/build-cjs/languageFacts/dataManager.js";
import types from "./package/build-cjs/htmlLanguageTypes.js";

let astral = "";
let basic = "";
let didCheckAstralEntity = false;
let didCheckBasicEntity = false;

const dataManager = new facts.HTMLDataManager({});
const htmlHover = new hover.HTMLHover({}, dataManager);
const htmlParser = new parser.HTMLParser(dataManager);

const getEntityHover = (html: string) => {
  const document = types.TextDocument.create("file:///site/index.html", "html", 0, html);
  const result = htmlHover.doHover(document, { line: 0, character: html.indexOf("&") + 1 }, htmlParser.parse(html, []));
  const text = result === null ? "" : String(result.contents);
  return text.slice(text.indexOf("U+"), text.lastIndexOf("'"));
};

export const checkAstralEntity = () => {
  didCheckAstralEntity = true;
  astral = getEntityHover("<p>&Aopf;</p>");
};

export const checkBasicEntity = () => {
  didCheckBasicEntity = true;
  basic = getEntityHover("<p>&copy;</p>");
};

export const hoverNamesCodePoint = () =>
  (!didCheckAstralEntity || astral === "U+1D538") && (!didCheckBasicEntity || basic === "U+00A9");
