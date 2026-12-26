import assert from "node:assert/strict";
import test from "node:test";
import { manifestProblems } from "./manifest-rules.mjs";

const latex = { id: "a-thesis", name: "A thesis", engine: "xetex", main_doc: "main.tex", license: { spdx: "MIT" }, requires: { fonts: [] } };
const problems = (change, files = ["main.tex", "main.typ", "main.md", "Statics & Dynamics.tex", "a;b.tex", "论文/my paper (1).tex"]) => manifestProblems({ ...latex, ...change }, "a-thesis", files);

test("manifests every Oleafly release can read have no problems", () => {
  for (const change of [
    {},
    { document_type: "thesis" },
    { kind: "document" },
    { kind: "image", engine: "typst", main_doc: "main.typ" },
    { engine: "typst", main_doc: "main.typ", requires: { fonts: ["typst-text"] } },
    { engine: "markdown", main_doc: "main.md" },
    { main_doc: "论文/my paper (1).tex" },
    { engine: "latexmk", tex_flavor: "xelatex", main_doc: "论文/my paper (1).tex" },
    { license: { author: "a", label: "Unlicensed (no license stated)" } },
    ...["pdflatex", "xelatex", "lualatex", "uplatex", "platex"].map((tex_flavor) => ({ engine: "latexmk", tex_flavor })),
  ]) {
    assert.deepEqual(problems(change), [], JSON.stringify(change));
  }
});

test("each value the app drops a template for is reported", () => {
  for (const [change, expected] of [
    [{ kind: "thesis" }, /document_type/],
    [{ engine: "pdflatex" }, /engine must be one of/],
    [{ engine: "constructor" }, /engine must be one of/],
    [{ engine: "typst" }, /cannot compile main\.tex/],
    [{ license: { spdx: null } }, /license\.spdx must be text/],
    [{ license: { spdx: "MIT", author: null } }, /license\.author must be text/],
    [{ description: null }, /description must be text/],
    [{ id: "another" }, /folder name a-thesis/],
    [{ main_doc: "gone.tex" }, /gone\.tex is not in the folder/],
    [{ main_doc: "Statics & Dynamics.tex" }, /cannot compile a file named/],
    [{ engine: "latexmk", tex_flavor: "xelatex", main_doc: "a;b.tex" }, /cannot compile a file named/],
    [{ engine: "latexmk" }, /go together/],
    [{ tex_flavor: "pdflatex" }, /go together/],
    [{ engine: "latexmk", tex_flavor: "pdftex" }, /tex_flavor must be one of/],
    [{ engine: "latexmk", tex_flavor: "platex", requires: { tex_flavor: "platex" } }, /top level/],
    [{ requires: { fonts: ["Fandol"] } }, /no font pack named Fandol/],
  ]) {
    const found = problems(change);
    assert.equal(found.length, 1, `${JSON.stringify(change)}: ${found.join("; ")}`);
    assert.match(found[0], expected);
  }
});
