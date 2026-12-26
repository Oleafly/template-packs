const LATEX = /\.(tex|ltx|latex)$/i;
const DOCUMENTS = { xetex: LATEX, latexmk: LATEX, typst: /\.typ$/i, markdown: /\.(md|markdown)$/i };
const UNCOMPILABLE_NAMES = { xetex: /[\p{Cc}{}\\%#$&^~]/u, latexmk: /(?![-\w/. ()[\],+=@'])[\x00-\x7f]|\p{Cc}/u };
const FLAVORS = ["pdflatex", "xelatex", "lualatex", "uplatex", "platex"];
const PROJECT_KINDS = ["document", "image"];
const FONT_PACKS = ["lato", "ptsans", "ptserif", "typst-cjk", "typst-icons", "typst-mono", "typst-sans", "typst-text"];
const REQUIRED_TEXT = ["id", "name", "main_doc", "engine"];
const OPTIONAL_TEXT = ["category", "description"];
const LICENSE_TEXT = ["spdx", "author", "url"];

const oneOf = (values) => values.map((value) => `"${value}"`).join(", ");

export function manifestProblems(manifest, folder, files) {
  const problems = [];
  const text = (value) => typeof value === "string";
  for (const key of REQUIRED_TEXT) {
    if (!text(manifest[key]) || manifest[key] === "") problems.push(`${key} must be text`);
  }
  for (const key of OPTIONAL_TEXT) {
    if (key in manifest && !text(manifest[key])) problems.push(`${key} must be text; leave it out when there is none`);
  }
  for (const key of LICENSE_TEXT) {
    const license = manifest.license ?? {};
    if (key in license && !text(license[key])) problems.push(`license.${key} must be text; leave it out when there is none`);
  }
  if (manifest.id !== folder || !/^[\w-]+$/.test(folder)) problems.push(`id must equal the folder name ${folder}`);
  const document = Object.hasOwn(DOCUMENTS, manifest.engine) ? DOCUMENTS[manifest.engine] : null;
  if (!document) problems.push(`engine must be one of ${oneOf(Object.keys(DOCUMENTS))}`);
  else if (!document.test(manifest.main_doc)) problems.push(`engine ${manifest.engine} cannot compile ${manifest.main_doc}`);
  if (document && UNCOMPILABLE_NAMES[manifest.engine]?.test(manifest.main_doc)) problems.push(`LaTeX cannot compile a file named ${manifest.main_doc}`);
  if (!files.includes(manifest.main_doc)) problems.push(`main_doc ${manifest.main_doc} is not in the folder`);
  if (manifest.kind != null && !PROJECT_KINDS.includes(manifest.kind)) {
    problems.push(`kind must be ${oneOf(PROJECT_KINDS)} or left out; say what the document is in document_type`);
  }
  if (manifest.requires?.tex_flavor !== undefined) problems.push("tex_flavor belongs at the top level, not under requires");
  if (manifest.tex_flavor != null && !FLAVORS.includes(manifest.tex_flavor)) problems.push(`tex_flavor must be one of ${oneOf(FLAVORS)}`);
  if ((manifest.engine === "latexmk") !== (manifest.tex_flavor != null)) problems.push("engine latexmk and tex_flavor go together");
  for (const font of manifest.requires?.fonts ?? []) {
    if (!FONT_PACKS.includes(font)) problems.push(`Oleafly has no font pack named ${font}`);
  }
  return problems;
}
