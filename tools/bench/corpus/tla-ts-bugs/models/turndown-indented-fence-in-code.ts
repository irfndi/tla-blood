import TurndownService from "./module.js";

let tested = false;
let openingFence = "";
let markdown = "";
let expectedMarkdown = "";

export const checkIndentedFence = () => {
  tested = true;
  const service = new TurndownService({ codeBlockStyle: "fenced" });
  expectedMarkdown = "````\na\n  ```\nb\n````";
  markdown = service.turndown("<pre><code>a\n  ```\nb</code></pre>");
  openingFence = markdown.split("\n")[0];
};

export const checkUnindentedFence = () => {
  tested = true;
  const service = new TurndownService({ codeBlockStyle: "fenced" });
  expectedMarkdown = "````\na\n```\nb\n````";
  markdown = service.turndown("<pre><code>a\n```\nb</code></pre>");
  openingFence = markdown.split("\n")[0];
};

export const fenceIsLongerThanCodeRun = () => !tested || (
  openingFence === "````" && markdown === expectedMarkdown
);
