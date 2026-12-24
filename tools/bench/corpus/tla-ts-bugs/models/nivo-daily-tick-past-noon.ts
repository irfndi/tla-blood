import { getScaleTicks } from "./module.js";
import { scaleUtc } from "d3-scale";

let tested = false;
let result = 0;
let expected = 0;

export const endAtNoon = () => {
  const scale = scaleUtc().domain([new Date(1704067200000), new Date(1704196800000)]);
  scale.useUTC = true;
  tested = true;
  result = getScaleTicks(scale, "every day").length;
  expected = 2;
};

export const endAtMidnight = () => {
  const scale = scaleUtc().domain([new Date(1704067200000), new Date(1704153600000)]);
  scale.useUTC = true;
  tested = true;
  result = getScaleTicks(scale, "every day").length;
  expected = 2;
};

export const ticksStayInRange = () => !tested || result === expected;
