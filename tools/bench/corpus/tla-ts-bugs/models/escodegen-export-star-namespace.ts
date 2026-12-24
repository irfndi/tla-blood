import { parse } from "./node_modules/acorn/dist/acorn.mjs";
import escodegen from "./module.js";

let tested = false;
let source = "";
let code = "";

const emit = (text: string) => {
  tested = true;
  source = text;
  code = escodegen.generate(parse(text, { ecmaVersion: "latest", sourceType: "module" }));
};

export const GenerateExportStarNamespace = () => emit('export * as ns from "./x.js";');

export const GenerateExportStar = () => emit('export * from "./x.js";');

export const keepsNamespace = () =>
  !tested || code === (source === 'export * from "./x.js";' ? "export * from './x.js';" : "export * as ns from './x.js';");