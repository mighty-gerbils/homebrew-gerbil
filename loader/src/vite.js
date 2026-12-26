// The plugin for vite and rollup
import path from 'path';
import { compile } from './compile.js';

export default function gerbil(options = {}) {
  return {
    name: 'gerbil-loader',
    async transform(source, id) {
      const file = id.split('?')[0];
      if (!file.endsWith('.ss')) return null;
      const { code, dependencies } = await compile(file, options);
      // vite has / in its paths on Windows too
      for (const file of dependencies) this.addWatchFile(file.replaceAll(path.sep, '/'));
      return { code, map: { mappings: '' } };
    }
  };
}
