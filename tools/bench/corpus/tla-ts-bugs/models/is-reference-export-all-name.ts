import isReference from "./package/src/index.js";

const identifier = (name: string) => ({ type: "Identifier", name });

const exportAll = {
  type: "ExportAllDeclaration",
  exported: identifier("foo"),
  source: { type: "Literal", value: "x", raw: "'x'" },
  attributes: [],
};

const exportSpecifier = {
  type: "ExportSpecifier",
  local: identifier("bar"),
  exported: identifier("foo"),
};

let tested = false;
let exportAllName = "";
let exportAsName = "";
let exportedLocal = "";
let didCheckExportAsName = false;
let didCheckExportedLocal = false;

export const checkExportAllName = () => {
  tested = true;
  exportAllName = String(isReference(exportAll.exported, exportAll));
};

export const checkExportAsName = () => {
  didCheckExportAsName = true;
  exportAsName = String(isReference(exportSpecifier.exported, exportSpecifier));
};

export const checkExportedLocal = () => {
  didCheckExportedLocal = true;
  exportedLocal = String(isReference(exportSpecifier.local, exportSpecifier));
};

export const exportNamesAreNotReferences = () =>
  (!tested || exportAllName === "false") &&
  (!didCheckExportAsName || exportAsName === "false") &&
  (!didCheckExportedLocal || exportedLocal === "true");