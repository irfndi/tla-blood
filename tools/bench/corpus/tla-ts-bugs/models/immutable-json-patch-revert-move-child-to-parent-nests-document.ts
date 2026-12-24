import { immutableJSONPatch, revertJSONPatch } from "./module.js";

let destination = "";
let moved = "";
let restored = "";

const moveAndRevert = (path: string) => {
  const document = { user: { name: { first: "Ada" }, id: 7 } };
  const operations: { op: "move"; from: string; path: string }[] = [
    { op: "move", from: "/user/name/first", path },
  ];
  destination = path;
  const updated = immutableJSONPatch(document, operations);
  moved = JSON.stringify(updated);
  const revert = revertJSONPatch(document, operations);
  restored = JSON.stringify(immutableJSONPatch(updated, revert));
};

export const revertMoveToParent = () => moveAndRevert("/user/name");

export const revertMoveToRoot = () => moveAndRevert("");

export const revertRestoresDocument = () =>
  (moved === "" && restored === "") ||
  (moved === (destination === "" ? '"Ada"' : '{"user":{"name":"Ada","id":7}}') &&
    restored === '{"user":{"name":{"first":"Ada"},"id":7}}');
