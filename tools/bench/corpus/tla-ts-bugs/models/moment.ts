import moment from "./module.js";

let original = "";
let restored = "";
let expected = "";

export const apply = (february: boolean, reverse: boolean) => {
  expected = february ? "2024-01-31" : reverse ? "2023-12-31" : "2024-01-02";
  const sign = reverse ? -1 : 1;
  const delta = moment.duration({ months: sign, days: -30 * sign });
  const saved = moment.duration(delta.toISOString());
  const start = moment.utc([2024, february ? 1 : 0, 1]);
  original = start.clone().add(delta).format("YYYY-MM-DD");
  restored = start.clone().add(saved).format("YYYY-MM-DD");
};

export const applyMinus29Days = () => {
  expected = "2024-01-03";
  const delta = moment.duration({ months: 1, days: -29 });
  const saved = moment.duration(delta.toISOString());
  const start = moment.utc([2024, 0, 1]);
  original = start.clone().add(delta).format("YYYY-MM-DD");
  restored = start.clone().add(saved).format("YYYY-MM-DD");
};

export const keepsDate = () => original === restored && restored === expected;
