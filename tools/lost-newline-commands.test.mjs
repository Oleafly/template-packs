import assert from "node:assert/strict";
import { execFileSync } from "node:child_process";
import { existsSync, mkdirSync, mkdtempSync, rmSync, writeFileSync } from "node:fs";
import { tmpdir } from "node:os";
import { join } from "node:path";
import test from "node:test";
import { fileURLToPath } from "node:url";
import { damagedLatexFiles, lostNewlineCommands } from "./lost-newline-commands.mjs";

const IMPORTER = fileURLToPath(new URL("../scripts/import-open-corpus.mjs", import.meta.url));
const WHOLE = "\\documentclass{article}\n\\begin{document}\n\\noindent One\\newpage\n$a \\neq \\nu$\n\\end{document}\n";
const DAMAGED = WHOLE.replaceAll("\\n", "\n");

function withFolder(run) {
  const root = mkdtempSync(join(tmpdir(), "lost-newline-"));
  try {
    return run(root);
  } finally {
    rmSync(root, { recursive: true, force: true });
  }
}

function write(path, content) {
  mkdirSync(join(path, ".."), { recursive: true });
  writeFileSync(path, content);
}

test("names each command that lost its first two characters", () => {
  assert.deepEqual(lostNewlineCommands(DAMAGED), [
    { line: 4, command: "\\noindent" },
    { line: 5, command: "\\newpage" },
    { line: 7, command: "\\neq" },
    { line: 8, command: "\\nu" },
  ]);
  assert.equal(lostNewlineCommands(DAMAGED.replaceAll("\n", "\r\n")).length, 4);
  assert.equal(lostNewlineCommands("\\If{a} {\nl \\Return\nl \n}\n$\\mu,\nu,\\xi$\n").length, 3);
});

test("accepts whole files and ordinary words at the start of a line", () => {
  assert.deepEqual(lostNewlineCommands(WHOLE), []);
  assert.deepEqual(lostNewlineCommands("One\nequal under existing\nodes and units\n"), []);
  assert.deepEqual(lostNewlineCommands("Rad\nu slovu\nl'eau\nl = 40\nu，v，w\n"), []);
});

test("looks in subfolders and only at LaTeX files", () => {
  withFolder((root) => {
    write(join(root, "main.tex"), WHOLE);
    write(join(root, "parts", "one.tex"), DAMAGED);
    write(join(root, "notes.md"), DAMAGED);
    assert.deepEqual(damagedLatexFiles(root).map(({ file }) => file), ["parts/one.tex"]);
  });
});

test("the importer leaves damaged templates out and reports them", () => {
  withFolder((root) => {
    const documents = ["whole", "damaged"].map((name) => ({
      id: `overleaf/ol-${name}`,
      source: "overleaf",
      license: "CC-BY-4.0",
      format: "latex",
      category: "misc",
      main_doc: "main.tex",
      relative_path: `processed/${name}/main.tex`,
    }));
    write(join(root, "dataset", "catalog.json"), JSON.stringify({ documents }));
    write(join(root, "dataset", "processed", "whole", "main.tex"), WHOLE);
    write(join(root, "dataset", "processed", "damaged", "main.tex"), DAMAGED);
    mkdirSync(join(root, "packs"));

    const output = execFileSync(process.execPath, [IMPORTER], {
      cwd: root,
      env: { ...process.env, DATASET_ROOT: join(root, "dataset") },
      encoding: "utf8",
    });

    const summary = JSON.parse(output);
    assert.equal(summary.added, 1);
    assert.deepEqual(summary.damaged, [{ id: "overleaf/ol-damaged", files: ["main.tex"] }]);
    assert.ok(existsSync(join(root, "packs", "open-misc", "os-overleaf-whole", "main.tex")));
    assert.ok(!existsSync(join(root, "packs", "open-misc", "os-overleaf-damaged")));
  });
});
