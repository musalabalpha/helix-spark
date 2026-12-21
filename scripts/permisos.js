// Mac: agrega reglas de solo lectura a ~/.claude/settings.json sin tocar lo demás.
// Uso: osascript -l JavaScript permisos.js <settings.json> <regla>...
// Si el archivo no es JSON válido, no lo cambia (JSON.parse lanza error y osascript sale con error).
ObjC.import('Foundation');
function run(argv) {
  var p = argv[0], o = {};
  if ($.NSFileManager.defaultManager.fileExistsAtPath(p)) {
    var s = $.NSString.stringWithContentsOfFileEncodingError(p, $.NSUTF8StringEncoding, null).js;
    if (s && s.trim()) o = JSON.parse(s.replace(/^\uFEFF/, ''));
  }
  if (typeof o !== 'object' || o === null || Array.isArray(o)) throw new Error('settings.json no es un objeto');
  o.permissions = o.permissions || {};
  var a = o.permissions.allow = o.permissions.allow || [], n = 0;
  argv.slice(1).forEach(function (r) { if (a.indexOf(r) < 0) { a.push(r); n++; } });
  if (!n) return 'permisos: ya estaban';
  $(JSON.stringify(o, null, 2) + '\n').writeToFileAtomicallyEncodingError(p, true, $.NSUTF8StringEncoding, null);
  return 'permisos: listo, thw ya puede leer su carpeta sin preguntar';
}
