///|
fn builtin_name_regexp(func : BuiltinFunction) -> String {
  match func {
    RegExpConstructor => "RegExp"
    RegExpExec => "exec"
    RegExpTest => "test"
    RegExpToString => "toString"
    RegExpCompile => "compile"
    RegExpEscape => "escape"
    RegExpGetFlags => "get flags"
    RegExpGetSource => "get source"
    RegExpGetGlobal => "get global"
    RegExpGetIgnoreCase => "get ignoreCase"
    RegExpGetMultiline => "get multiline"
    RegExpGetDotAll => "get dotAll"
    RegExpGetUnicode => "get unicode"
    RegExpGetUnicodeSets => "get unicodeSets"
    RegExpGetSticky => "get sticky"
    RegExpGetHasIndices => "get hasIndices"
    RegExpSymbolMatch => "[Symbol.match]"
    RegExpSymbolMatchAll => "[Symbol.matchAll]"
    RegExpSymbolReplace => "[Symbol.replace]"
    RegExpSymbolSearch => "[Symbol.search]"
    RegExpSymbolSplit => "[Symbol.split]"
    RegExpStringIteratorNext => "next"
    _ => ""
  }
}

///|
fn builtin_length_regexp(func : BuiltinFunction) -> Int32 {
  match func {
    RegExpConstructor => 2
    RegExpExec => 1
    RegExpTest => 1
    RegExpToString => 0
    RegExpCompile => 2
    RegExpEscape => 1
    RegExpGetFlags => 0
    RegExpGetSource => 0
    RegExpGetGlobal => 0
    RegExpGetIgnoreCase => 0
    RegExpGetMultiline => 0
    RegExpGetDotAll => 0
    RegExpGetUnicode => 0
    RegExpGetUnicodeSets => 0
    RegExpGetSticky => 0
    RegExpGetHasIndices => 0
    RegExpSymbolMatch => 1
    RegExpSymbolMatchAll => 1
    RegExpSymbolReplace => 2
    RegExpSymbolSearch => 1
    RegExpSymbolSplit => 2
    RegExpStringIteratorNext => 0
    _ => 0
  }
}
