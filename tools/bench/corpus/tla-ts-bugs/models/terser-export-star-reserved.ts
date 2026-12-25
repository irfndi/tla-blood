import { minify } from "./module.js";

let tested = false;
let source = "";
let code = "";

const attempt = (text: string) =>
  tested ||
  minify(text, { module: true }).then(
    (result: { code: string }) => {
      tested = true;
      source = text;
      code = String(result.code);
    },
    (error: Error) => {
      tested = true;
      source = text;
      code = "threw " + error.message;
    },
  );

export const MinifyExportStarDefault = () => attempt('export * as default from "./x.js";');

export const MinifyExportStarNamespace = () => attempt('export * as ns from "./x.js";');

export const acceptsReservedNamespace = () =>
  !tested || code === (source === 'export * as ns from "./x.js";' ? 'export*as ns from"./x.js";' : 'export*as default from"./x.js";');