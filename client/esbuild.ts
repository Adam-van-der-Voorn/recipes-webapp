#!/usr/bin/env node

import esbuild from "esbuild";
import type { BuildOptions } from "esbuild";

const args = process.argv.slice(2);
const isDev = args.includes("dev");

const config: BuildOptions = {
  bundle: true,
  platform: "browser",
  format: "esm",
  target: "esnext",
  treeShaking: true,
  logLevel: "silent",
  define: {
    "CONST_IS_DEV_BUILD": `${isDev}`,
    "global": "window",
  },
};

const mainConfig: BuildOptions = {
  entryPoints: [`./src/index.tsx`],
  minify: !isDev,
  sourcemap: true,
  outfile: `./dist/static/js/main.bundle.js`,
  ...config,
};

const serviceWorkerConfig: BuildOptions = {
  entryPoints: [`./src/service-worker.js`],
  outdir: `./dist`,
  ...config,
};

void esbuild.build(mainConfig);
void esbuild.build(serviceWorkerConfig);
