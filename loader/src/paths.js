// Gerbil in JavaScript has Unix paths on every system. D:\a\b.ss of Windows, which vite
// writes as D:/a/b.ss, is /D:/a/b.ss there. On other systems these are the same paths.
import nodeFs from 'fs';
import nodePath from 'path';

const drive = /^\/[A-Z]:(?=\/|$)/;

/**
 * @param {object} [path] node's path, or path.win32 to test this on another system
 * @param {object} [fs] node's fs
 * @returns {{toGerbil: (file: string) => string, fromGerbil: (file: string) => string,
 *   disk: object}} disk is fs for the paths of Gerbil, see createGerbil
 */
export function gerbilPaths(path = nodePath, fs = nodeFs) {
  if (path.sep === '/') return { toGerbil: (file) => file, fromGerbil: (file) => file, disk: fs };

  const toGerbil = (file) =>
    '/' + path.normalize(file).replaceAll('\\', '/').replace(/^[a-z]:/, (name) => name.toUpperCase());
  const fromGerbil = (file) => (drive.test(file) ? path.normalize(`${file.slice(1)}/.`) : file);
  // the others, such as /gerbil/lib, are only in Gerbil's memory
  const onDisk = (name, missing) => (file, ...rest) =>
    drive.test(file) ? fs[name](fromGerbil(file), ...rest) : missing;
  return {
    toGerbil, fromGerbil,
    disk: {
      statSync: onDisk('statSync'),
      existsSync: onDisk('existsSync', false),
      readdirSync: onDisk('readdirSync', []),
      readFileSync: onDisk('readFileSync')
    }
  };
}
