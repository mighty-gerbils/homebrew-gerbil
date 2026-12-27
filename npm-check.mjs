// Install the published npm packages in a new directory and use them: in Node.js,
// and in small vite and webpack projects.
//
// usage: node npm-check.mjs DIRECTORY [LOADER]
//
// DIRECTORY must not exist. Give it a name with a space, as many paths of Windows have.
// LOADER is src/gerbil/js/gerbil-loader of a checkout, to try that instead of the
// published gerbil-loader, with its own tests.
import { execFileSync, execSync } from 'node:child_process';
import fs from 'node:fs';
import os from 'node:os';
import path from 'node:path';

const versions = {
  'gambit-scheme': '4.9.800',
  'gambit-loader': '0.2.0',
  'gerbil-scheme': '0.19.0',
  'gerbil-loader': '0.1.0'
};
const bundlers = { vite: '8.4.6', webpack: '5.114.4', rolldown: '^1.5.0', rollup: '^4.0.0', '@rspack/core': '^1.0.0',
                   '@swc/core': '^1.16.30' };   // for trim
// PACKAGES is a directory with packages that aren't published, NAME-VERSION.tgz
const packages = process.env.PACKAGES && path.resolve(process.env.PACKAGES);
if (packages) {
  for (const name of Object.keys(versions)) {
    const file = fs.readdirSync(packages).find((file) => file.startsWith(`${name}-`) && file.endsWith('.tgz'));
    if (!file) throw new Error(`no ${name} in ${packages}`);
    versions[name] = `file:${path.join(packages, file).replaceAll('\\', '/')}`;
  }
}
const limit = 10 * 60 * 1000;            // milliseconds, for each step

if (!process.argv[2]) throw new Error('usage: node npm-check.mjs DIRECTORY [LOADER]');
const dir = path.resolve(process.argv[2]);
fs.mkdirSync(dir);
const write = (name, text) => {
  fs.mkdirSync(path.dirname(path.join(dir, name)), { recursive: true });
  fs.writeFileSync(path.join(dir, name), text);
};
// the output, also if it doesn't end with a newline
const node = (...args) =>
  execFileSync(process.execPath, args, { cwd: dir, encoding: 'utf8', timeout: limit,
                                         stdio: ['ignore', 'pipe', 'pipe'] });

let failures = 0;
// ONLY is a regular expression, for some of the steps
const only = new RegExp(process.env.ONLY ?? '');
function step(name, run) {
  if (!only.test(name)) return;
  const start = Date.now();
  let problem;
  try { run(); } catch (exn) {
    problem = [exn.message, exn.stdout, exn.stderr].filter(Boolean).join('\n');
  }
  if (problem) failures++;
  console.log(`${problem ? 'FAIL' : 'ok  '} ${name} (${((Date.now() - start) / 1000).toFixed(1)} s)`);
  if (problem) console.log(problem);
}
function expect(got, expected) {
  if (got.trim() !== expected) throw new Error(`expected ${expected}, but got:\n${got}`);
}

console.log(`Node.js ${process.version}, ${process.platform} ${process.arch}, in ${dir}`);

write('package.json', JSON.stringify({
  name: 'npm-check', private: true, type: 'module',
  dependencies: { ...versions, ...bundlers }
}, null, 2));
// the public registry, whatever the user has, and versions of today too
write('pnpm-workspace.yaml', 'registry: https://registry.npmjs.org/\nminimumReleaseAge: 0\nallowBuilds:\n  "@swc/core": false\n' +
  (packages ? `overrides:\n${Object.entries(versions).map(([name, at]) => `  ${name}: ${JSON.stringify(at)}\n`).join('')}` : ''));
// pnpm is a .cmd file on Windows, which needs a shell
execSync('pnpm install', { cwd: dir, stdio: 'inherit', timeout: limit });

const loader = process.argv[3] && path.resolve(process.argv[3]);
if (loader) {
  const dist = path.join(dir, 'node_modules/gerbil-loader/dist');
  fs.rmSync(dist, { recursive: true });  // its files can be links to those of pnpm's store
  fs.cpSync(path.join(loader, 'src'), dist, { recursive: true });
  // the tests import from ../src
  for (const part of ['src', 'test']) {
    fs.cpSync(path.join(loader, part), path.join(dir, 'loader', part), { recursive: true });
  }
  step('gerbil-loader, test/paths.mjs', () => node('loader/test/paths.mjs'));
  step('gerbil-loader, test/test.mjs', () => {
    let output;
    try { output = node('loader/test/test.mjs'); } catch (exn) {
      output = exn.stdout ?? '';
      // it is for the gerbil-scheme of the same checkout; the published one has no js-sync
      const failed = output.match(/^FAIL .*/gm) ?? [];
      if (packages || failed.length !== 1 || !failed[0].startsWith('FAIL js-sync')) throw exn;
    }
    console.log(output);
  });
}

write('gambit.mjs', `
import { createGambit } from 'gambit-scheme';
const gambit = await createGambit();
console.log(await gambit.eval('(let fact ((n 10)) (if (= n 0) 1 (* n (fact (- n 1)))))'));
process.exit();
`);
step('gambit-scheme', () => expect(node('gambit.mjs'), '3628800'));

write('gerbil.mjs', `
import { createGerbil } from 'gerbil-scheme';
import fs from 'node:fs';
const gerbil = await createGerbil({ disk: fs });
await gerbil.eval('(def (square x) (* x x))');
console.log(JSON.stringify(await gerbil.eval('(map square [1 2 3])')));
process.exit();
`);
step('gerbil-scheme', () => expect(node('gerbil.mjs'), '[1,4,9]'));

// a package with a module in another directory, macros and a module of std
write('src/gerbil.pkg', '(package: check)\n');
write('src/main.ss', `
(import "lib/macros" :check/state :std/encoding/json)
(export run makeText)
(def (run n) (twice (next!)) (+ n (next!)))
(def (makeText n) (call-with-output-string (cut write-json <> (vector->list (make-vector n 7)))))
`);
write('src/state.ss', '(export next!) (def n 0) (def (next!) (set! n (+ n 1)) n)\n');
write('src/lib/macros.ss', '(export twice) (defrules twice () ((_ e) (begin e e)))\n');
write('src/fib.scm', '(define (fib n) (if (< n 2) n (+ (fib (- n 1)) (fib (- n 2)))))\n');
write('src/index.js', `
import { run, makeText } from './main.ss';
import { createGambit } from 'gambit-scheme';
import fib from './fib.scm';
const gambit = await createGambit();
await gambit.load(fib);
console.log(JSON.stringify([await run(10), await makeText(2), await gambit.eval('(fib 20)')]));
process.exit();
`);
const result = JSON.stringify([13, '[7,7]', 6765]);

write('vite.config.js', `
import gerbil from 'gerbil-loader/vite';
import gambit from 'gambit-loader/vite';
export default {
  plugins: [gerbil(), gambit()],
  ssr: { noExternal: true },
  build: { ssr: 'src/index.js', outDir: 'out-vite', target: 'esnext', minify: false }
};
`);
step('vite, build', () => node('node_modules/vite/bin/vite.js', 'build'));
step('vite, run', () => expect(node('out-vite/index.js'), result));

write('webpack.mjs', `
import path from 'node:path';
import webpack from 'webpack';
webpack({
  mode: 'production', target: 'node20', entry: './src/index.js',
  experiments: { outputModule: true },
  output: { path: path.join(import.meta.dirname, 'out-webpack'), filename: 'index.mjs', module: true,
            chunkFormat: 'module' },
  optimization: { minimize: false },
  module: { rules: [{ test: /\\.ss$/, use: 'gerbil-loader' }, { test: /\\.scm$/, use: 'gambit-loader' }] }
}, (error, stats) => {
  if (error || stats.hasErrors()) {
    console.error(error ?? stats.toString('errors-only'));
    process.exit(1);
  }
  process.exit();
});
`);
step('webpack, build', () => node('webpack.mjs'));
step('webpack, run', () => expect(node('out-webpack/index.mjs'), result));

// a module on the load path that is on another drive, if there is one. It is used at runtime.
const lib = fs.mkdtempSync(path.join(process.env.OTHER_DRIVE || os.tmpdir(), 'gerbil-lib-'));
console.log(`the program is on ${path.parse(dir).root}, and its library on ${path.parse(lib).root}`);
if (process.platform === 'win32' && path.parse(dir).root === path.parse(lib).root) {
  step('two drives', () => { throw new Error('both are on the same drive'); });
}
fs.writeFileSync(path.join(lib, 'helper.ss'), '(export twice) (def (twice x) (* 2 x))');
write('drives/program.ss', '(import :helper) (export f) (def (f x) (twice x))');
write('drives/index.js', `
import { f } from './program.ss';
console.log(await f(21));
process.exit();
`);
const options = JSON.stringify({ loadPath: [lib] });
const modules = JSON.stringify(path.join(dir, 'node_modules'));
write('drives/vite.config.js', `
import gerbil from 'gerbil-loader/vite';
export default {
  plugins: [gerbil(${options})], ssr: { noExternal: true }, resolve: { dedupe: ['gerbil-scheme'] },
  build: { ssr: 'drives/index.js', outDir: 'out-drives-vite', target: 'esnext', minify: false }
};
`);
write('drives/rollup.mjs', `
import { rollup } from 'rollup';
import gerbil from 'gerbil-loader/vite';
const bundle = await rollup({ input: 'drives/index.js', external: /^gerbil-scheme/, plugins: [gerbil(${options})] });
await bundle.write({ dir: 'out-drives-rollup', format: 'es', entryFileNames: 'index.mjs' });
process.exit();
`);
for (const [name, from] of [['webpack', 'webpack'], ['rspack', '@rspack/core']]) {
  write(`drives/${name}.mjs`, `
import path from 'node:path';
import * as bundler from '${from}';
(bundler.rspack ?? bundler.default)({
  mode: 'production', target: 'node20', entry: './drives/index.js',
  experiments: { outputModule: true },
  output: { path: path.resolve('out-drives-${name}'), filename: 'index.mjs', module: true, chunkFormat: 'module' },
  optimization: { minimize: false },
  resolve: { modules: [${modules}] }, resolveLoader: { modules: [${modules}] },
  module: { rules: [{ test: /\\.ss$/, use: [{ loader: 'gerbil-loader', options: ${options} }] }] }
}, (error, stats) => {
  if (error || stats.hasErrors()) {
    console.error(error ?? stats.toString('errors-only'));
    process.exit(1);
  }
  process.exit();
});
`);
}
step('two drives, vite', () => {
  node('node_modules/vite/bin/vite.js', 'build', '--config', 'drives/vite.config.js');
  expect(node('out-drives-vite/index.js'), '42');
});
for (const name of ['rollup', 'webpack', 'rspack']) {
  step(`two drives, ${name}`, () => {
    node(`drives/${name}.mjs`);
    expect(node(`out-drives-${name}/index.mjs`), '42');
  });
}
fs.rmSync(lib, { recursive: true });

console.log(failures ? `${failures} FAILED` : 'all ok');
process.exitCode = failures ? 1 : 0;
