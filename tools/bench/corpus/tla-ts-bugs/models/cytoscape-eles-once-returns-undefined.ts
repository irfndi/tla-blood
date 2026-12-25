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
  elements: [{ data: { id: "a" } }, { data: { id: "b" } }],
});
let steps = 0;
let handled = 0;
let returned = "collection";

const handler = () => {
  handled += 1;
};

export const listenOnce = () => {
  if (steps >= 3) return;
  steps += 1;
  const nodes = cy.nodes();
  const result = nodes.once("tap", handler);
  returned = result === nodes ? "collection" : typeof result;
};

export const listenOne = () => {
  if (steps >= 3) return;
  steps += 1;
  const nodes = cy.nodes();
  const result = nodes.one("tap", handler);
  returned = result === nodes ? "collection" : typeof result;
};

export const tap = () => {
  if (steps >= 3) return;
  steps += 1;
  cy.getElementById("a").emit("tap");
};

export const listenReturnsCollection = () => returned === "collection";
