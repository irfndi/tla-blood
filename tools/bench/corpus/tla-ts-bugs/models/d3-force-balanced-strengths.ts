import manyBody from "./package/src/manyBody.js";

export const run = (n: number) => {
  const nodes = [0, 1].map(index => ({ index, x: index, y: index, vx: 0, vy: 0 }));
  const force = manyBody().theta(0).strength(d => d.index === 0 ? 2 * n : -2 * n);
  force.initialize(nodes, () => 0.75);
  force(1);
  return nodes[0].vx;
};