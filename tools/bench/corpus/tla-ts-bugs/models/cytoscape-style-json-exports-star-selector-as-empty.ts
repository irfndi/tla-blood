import "node:path";

const hostConsole = console;
Object.defineProperty(globalThis, "console", {
  value: { warn: () => {}, error: () => {}, trace: () => {}, log: (text: string) => hostConsole.log(text) },
  configurable: true,
  writable: true,
});
const cytoscape = (await import("./module.js")).default;

const cy = cytoscape({
  headless: true,
  elements: [{ data: { id: "a" } }],
});
let steps = 0;
let selector = "node";
let exported = "node";

const restyle = (text: string) => {
  if (steps >= 2) return;
  steps += 1;
  selector = text;
  cy.style([{ selector: text, style: { opacity: 0.5 } }]);
  exported = cy.style().json()[0].selector;
};

export const styleAll = () => {
  restyle("*");
};

export const styleNodes = () => {
  restyle("node");
};

export const styleEdges = () => {
  restyle("edge");
};

export const exportKeepsSelector = () => exported === selector;
