import { Graph, deserializeGraph, serializeGraph } from "./module.js";

let tested = false;
let saved = "";
let reloaded = "";

export const reloadEdgeProps = () => {
  tested = true;
  const graph = new Graph<string, string>().addEdge("a", "b", { props: "road" });
  const copy = deserializeGraph(serializeGraph(graph));
  saved = graph.getEdgeProperties("a", "b") ?? "none";
  reloaded = copy.getEdgeProperties("a", "b") ?? "none";
};

export const reloadEdgeWeight = () => {
  tested = true;
  const graph = new Graph<string>().addEdge("a", "b", 7);
  const copy = deserializeGraph(serializeGraph(graph));
  saved = String(graph.getEdgeWeight("a", "b"));
  reloaded = String(copy.getEdgeWeight("a", "b"));
};

export const reloadKeepsEdgeData = () => !tested || reloaded === saved;
