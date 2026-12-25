import Fuse from "./package/src/core/index.ts";

export const run = (n: number) => {
  const engine = new Fuse(["Straße".repeat(n)], { ignoreDiacritics: true, includeMatches: true });
  const [hit] = engine.search("strasse".repeat(n));
  return hit.matches?.[0].indices[0][1] ?? -1;
};