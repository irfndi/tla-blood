import clone from "./package/source/clone.js";

export const run = (n: number) => {
  interface Link { next: Link }
  const last = {} as Link;
  last.next = last;
  let head = last;
  for (let index = 1; index < n; index++) head = { next: head };
  return clone(head);
};