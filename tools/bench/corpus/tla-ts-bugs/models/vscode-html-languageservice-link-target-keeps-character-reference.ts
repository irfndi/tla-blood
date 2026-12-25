import links from "./module.js";
import facts from "./package/build-cjs/languageFacts/dataManager.js";
import types from "./package/build-cjs/htmlLanguageTypes.js";

let escaped = "";
let plain = "";
let didCheckEscapedAmpersand = false;
let didCheckPlainLink = false;

const service = new links.HTMLDocumentLinks(new facts.HTMLDataManager({}));
const context = { resolveReference: (reference: string, base: string) => base.slice(0, base.lastIndexOf("/") + 1) + reference };

const getFirstTarget = (html: string) => {
  const document = types.TextDocument.create("file:///site/index.html", "html", 0, html);
  return service.findDocumentLinks(document, context)[0].target ?? "";
};

export const checkEscapedAmpersand = () => {
  didCheckEscapedAmpersand = true;
  escaped = getFirstTarget('<a href="https://example.com/search?q=1&amp;page=2">next</a>');
};

export const checkPlainLink = () => {
  didCheckPlainLink = true;
  plain = getFirstTarget('<a href="https://example.com/search?q=1">first</a>');
};

export const linkTargetIsDecoded = () =>
  (!didCheckEscapedAmpersand || escaped === "https://example.com/search?q=1&page=2") &&
  (!didCheckPlainLink || plain === "https://example.com/search?q=1");
