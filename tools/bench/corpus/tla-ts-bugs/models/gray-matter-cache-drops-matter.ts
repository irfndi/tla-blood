import buffer from "./node_modules/buffer/index.js";
import matter from "./module.js";

Object.defineProperty(globalThis, "Buffer", { value: buffer.Buffer, configurable: true, writable: true });

let tested = false;
let firstMatter = "";
let secondMatter = "";
let secondLanguage = "";
let secondStringify = "";

export const checkSecondCall = () => {
  if (tested) return;
  const source = "---\ntitle: Home\n---\nbody";
  const first = matter(source);
  const second = matter(source);
  tested = true;
  firstMatter = first.matter ?? "missing";
  secondMatter = second.matter ?? "missing";
  secondLanguage = second.language ?? "missing";
  secondStringify = typeof second.stringify;
};

let conversionChecked = false;
let writesYaml = false;

export const checkConversion = () => {
  if (conversionChecked) return;
  const source = "---\ntitle: Book\n---\nIntro";
  const first = matter(source);
  conversionChecked = true;
  try {
    const toml = first.stringify({}, {
      language: "toml",
      engines: { toml: { stringify: data => 'title = "' + data.title + '"' } },
    });
    const next = matter(source);
    const yaml = matter.stringify(next, {});
    writesYaml = toml === '---\ntitle = "Book"\n---\nIntro\n' && yaml === source + "\n";
  } catch {
    writesYaml = false;
  }
};

export const keepsFileProperties = () =>
  (!conversionChecked || writesYaml) &&
  (!tested || (secondMatter === firstMatter && secondLanguage === "yaml" && secondStringify === "function"));
