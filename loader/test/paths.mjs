// Test the paths of Windows on any system, with a drive C: that is a directory here
import assert from 'assert/strict';
import fs from 'fs';
import os from 'os';
import path from 'path';
import { createGerbil } from 'gerbil-scheme';
import { gerbilPaths } from '../src/paths.js';

const tmp = fs.mkdtempSync(path.join(os.tmpdir(), 'gerbil-loader-'));
process.on('exit', () => fs.rmSync(tmp, { recursive: true }));
const local = (file) => {
  assert.match(file, /^C:\\[^/]*$/);
  return path.join(tmp, ...file.slice(3).split('\\'));
};
const windowsFs = Object.fromEntries(['statSync', 'existsSync', 'readdirSync', 'readFileSync']
  .map((name) => [name, (file, ...rest) => fs[name](local(file), ...rest)]));
const { toGerbil, fromGerbil, disk } = gerbilPaths(path.win32, windowsFs);

assert.equal(toGerbil('C:\\my files\\a.ss'), '/C:/my files/a.ss');
assert.equal(toGerbil('C:/my files/a.ss'), '/C:/my files/a.ss');       // vite
assert.equal(toGerbil('c:\\x\\..\\a.ss'), '/C:/a.ss');
assert.equal(fromGerbil('/C:/my files/a.ss'), 'C:\\my files\\a.ss');
assert.equal(fromGerbil('/C:'), 'C:\\');
assert.equal(fromGerbil('/gerbil/lib/std.ssi'), '/gerbil/lib/std.ssi');
assert.equal(disk.statSync('/gerbil/lib', { throwIfNoEntry: false }), undefined);
assert.equal(disk.existsSync('/tmp'), false);

const unix = gerbilPaths(path.posix, fs);
assert.equal(unix.toGerbil('/a\\b/c.ss'), '/a\\b/c.ss');
assert.equal(unix.fromGerbil('/C:/a.ss'), '/C:/a.ss');
assert.equal(unix.disk, fs);

fs.mkdirSync(path.join(tmp, 'my files/lib'), { recursive: true });
fs.writeFileSync(path.join(tmp, 'my files/main.ss'),
                 '(import "lib/twice") (export f) (def (f x) (twice x))');
fs.writeFileSync(path.join(tmp, 'my files/lib/twice.ss'),
                 '(export twice) (defrules twice () ((_ e) (* 2 e)))');
const gerbil = await createGerbil({ disk });
const { sources, exports } = await gerbil.compileFile(toGerbil('C:\\my files\\main.ss'));
assert.deepEqual(Object.keys(exports), ['f']);
assert.deepEqual(Object.keys(sources).map(fromGerbil).sort(),
                 ['C:\\my files\\lib\\twice.ss', 'C:\\my files\\main.ss']);
console.log('paths ok');
process.exit();
