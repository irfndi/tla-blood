const output = console;
Object.defineProperty(globalThis, "console", {
  value: { log: output.log, warn: output.warn, error: output.error },
  writable: true,
  configurable: true
});
const cytoscape = (await import("./module.js")).default;
globalThis.console = output;

let tested = false;
let result = "";
let expected = "";

const measure = (both) => {
  const cy = cytoscape({ headless: true, elements: [
    { data: { id: "a" } },
    { data: { id: "b" } },
    { data: { id: "c" } },
    { data: { id: "d" } },
    { data: { id: "ab", source: "a", target: "b" } },
    { data: { id: "bc", source: "b", target: "c" } },
    { data: { id: "cb", source: "c", target: "b" } },
    { data: { id: "cd", source: "c", target: "d" } }
  ] });
  const routes = both ? cy.elements() : cy.elements().not("#cb");
  const blocks = routes.hopcroftTarjanBiconnected().components;
  tested = true;
  result = String(blocks.find(c => c.has("#bc")).edges().length);
  expected = both ? "2" : "1";
};

export const twoTrails = () => measure(true);
export const oneTrail = () => measure(false);

export const middleBlockHasAllTrails = () => !tested || result === expected;
