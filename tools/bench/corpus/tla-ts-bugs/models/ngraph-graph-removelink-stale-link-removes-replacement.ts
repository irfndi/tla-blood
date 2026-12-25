import createGraph from "./module.js";

const graph = createGraph();
const old = graph.addLink("a", "b");
graph.removeLink(old);
graph.addLink("a", "b");
let steps = 0;
let counted = 1;
let visited = 1;

const look = () => {
  steps += 1;
  counted = graph.getLinkCount();
  visited = 0;
  graph.forEachLinkedNode("a", () => {
    visited += 1;
  });
};

export const removeOldLinkAgain = () => {
  if (steps >= 3) return;
  graph.removeLink(old);
  look();
};

export const removeCurrentLink = () => {
  if (steps >= 3) return;
  graph.removeLink("a", "b");
  look();
};

export const addOtherLink = () => {
  if (steps >= 3) return;
  graph.addLink("a", "c");
  look();
};

export const countMatchesNodeLinks = () => counted === visited;
