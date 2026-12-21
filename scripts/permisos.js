// Mac: agrega reglas de solo lectura a ~/.claude/settings.json sin tocar lo demás.
// Uso: osascript -l JavaScript permisos.js <settings.json> <regla>...
// Si el archivo no se puede leer como JSON en UTF-8, no lo cambia: lanza error y osascript sale con error.
ObjC.import('Foundation');
function run(argv) {
  var fm = $.NSFileManager.defaultManager, u = argv[0], o = {}, existe = fm.fileExistsAtPath(u);
  var p = existe ? $(u).stringByResolvingSymlinksInPath.js : u; // si es enlace, se escribe en su destino
  if (existe) {
    var ns = $.NSString.stringWithContentsOfFileEncodingError(p, $.NSUTF8StringEncoding, null);
    if (ns.isNil()) throw new Error('settings.json no está en UTF-8');
    var s = ns.js;
    if (s.trim()) o = JSON.parse(s.replace(/^\uFEFF/, ''));
  }
  var obj = function (x) { return typeof x === 'object' && x !== null && !Array.isArray(x); };
  if (!obj(o)) throw new Error('settings.json no es un objeto');
  if (o.permissions == null) o.permissions = {};
  if (!obj(o.permissions)) throw new Error('permissions no es un objeto');
  if (o.permissions.allow == null) o.permissions.allow = [];
  var a = o.permissions.allow, n = 0;
  if (!Array.isArray(a)) throw new Error('permissions.allow no es una lista');
  argv.slice(1).forEach(function (r) { if (a.indexOf(r) < 0) { a.push(r); n++; } });
  if (!n) return 'permisos: ya estaban';
  var dir = $(p).stringByDeletingLastPathComponent;
  fm.createDirectoryAtPathWithIntermediateDirectoriesAttributesError(dir, true, $(), null);
  if (existe) {
    var b = u + '.antes-de-thw';
    fm.removeItemAtPathError(b, null);
    if (!fm.copyItemAtPathToPathError(p, b, null)) throw new Error('no pude hacer el respaldo');
  }
  if (!$(JSON.stringify(o, null, 2) + '\n').writeToFileAtomicallyEncodingError(p, true, $.NSUTF8StringEncoding, null)) throw new Error('no pude escribir');
  if (!existe) fm.setAttributesOfItemAtPathError($({NSFilePosixPermissions: 384}), p, null); // 600
  return 'permisos: listo, thw ya puede leer su carpeta sin preguntar';
}
