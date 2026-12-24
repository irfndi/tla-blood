import { LinkList } from "./module.js";

let tested = false;
let items = "";
let withoutUnique = "";
let didPushWithoutUnique = false;

export const pushAfterUnique = () => {
  tested = true;
  const list = new LinkList([1, 2, 2]);
  list.unique();
  list.pushBack(3);
  items = [...list].join(",");
};

export const pushWithoutUnique = () => {
  didPushWithoutUnique = true;
  const list = new LinkList([1, 2]);
  list.pushBack(3);
  withoutUnique = [...list].join(",");
};

export const pushBackAppends = () =>
  (!tested || items === "1,2,3") && (!didPushWithoutUnique || withoutUnique === "1,2,3");
