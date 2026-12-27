// node --stack-size=3900 bench.mjs <gerbil-scheme dir> [rounds]
// Times a few loops that spend their time in compiled std code. Prints the best of the rounds.
import path from 'path';
import { pathToFileURL } from 'url';

const dir = process.argv[2];
const rounds = Number(process.argv[3] ?? 5);
const { createGerbil } = await import(pathToFileURL(path.join(dir, 'dist/index.js')));
const gerbil = await createGerbil({ stdout: () => {} });
const evaluate = gerbil.eval;

await evaluate(`(import :std/iter :std/encoding/json :std/encoding/base64 :std/format :std/text/rx)`);
await evaluate(`(def data (list->hash-table
  (for/collect (i (in-range 200)) (cons (format "key%a" i) [i (* 1.5 i) "text" #t (void)]))))
(def json-text (json->string data))
(def bytes (make-u8vector 200000 65))
(def rx (compile-rx "(\\\\w+)@(\\\\w+(?:\\\\.\\\\w+)*)"))
(def subject (string-append (make-string 20000 #\\a) " write to drew@example.com today"))`);

const benches = {
  'json': '(for (_ (in-range 30)) (string->json (json->string data)))',
  'base64': '(for (_ (in-range 5)) (base64-decode (base64-encode bytes)))',
  'format': '(for (i (in-range 1000)) (format "%a %s %d %x" i "str" i i))',
  'rx': '(for (_ (in-range 20)) (rx-search rx subject))',
};

const results = {};
for (const [name, code] of Object.entries(benches)) {
  await evaluate(code);                 // warm up
  let best = Infinity;
  for (let r = 0; r < rounds; r++) {
    const t = performance.now();
    await evaluate(code);
    best = Math.min(best, performance.now() - t);
  }
  results[name] = Math.round(best);
  console.log(`${name.padEnd(8)} ${Math.round(best)} ms`);
}
console.log(JSON.stringify(results));
