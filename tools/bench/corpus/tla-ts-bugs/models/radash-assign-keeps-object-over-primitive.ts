import { assign } from "./module.js";

let tested = false;
let retries = "";
let cache = "";
let plain = "";
let groups = "";
let didOverrideNumber = false;
let didMergeGroups = false;

export const overrideObjects = () => {
  tested = true;
  const merged = assign({ retries: { max: 3 }, cache: { ttl: 60 } }, { retries: 0, cache: null });
  retries = JSON.stringify(merged.retries);
  cache = JSON.stringify(merged.cache);
};

export const overrideNumber = () => {
  didOverrideNumber = true;
  plain = JSON.stringify(assign({ retries: 3 }, { retries: 0 }).retries);
};

export const mergeGroups = () => {
  didMergeGroups = true;
  const jobs = Object.groupBy(["x"], () => "east");
  const merged = assign({ jobs: { west: ["y"] } }, { jobs });
  groups = JSON.stringify([merged.jobs.west, merged.jobs.east]);
};

export const rightValueReplacesObject = () =>
  (!tested || (retries === "0" && cache === "null")) &&
  (!didOverrideNumber || plain === "0") &&
  (!didMergeGroups || groups === '[["y"],["x"]]');
