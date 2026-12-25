///|
fn builtin_name_misc(func : BuiltinFunction) -> String {
  match func {
    FunctionCall => "call"
    FunctionApply => "apply"
    FunctionBind => "bind"
    FunctionToString => "toString"
    FunctionProtoLineNumber => "get lineNumber"
    FunctionProtoColumnNumber => "get columnNumber"
    FunctionSymbolHasInstance => "[Symbol.hasInstance]"
    FunctionConstructor => "Function"
    Escape => "escape"
    Unescape => "unescape"
    SpeciesGetter => "get [Symbol.species]"
    WorkerConstructor => "Worker"
    WorkerPostMessage => "postMessage"
    StdSprintf => "sprintf"
    StdLoadScript => "loadScript"
    StdTmpfile => "tmpfile"
    StdOpen => "open"
    StdLoadFile => "loadFile"
    StdPopen => "popen"
    StdParseExtJSON => "parseExtJSON"
    StdFdopen => "fdopen"
    StdGc => "gc"
    Print => "print"
    _ => ""
  }
}

///|
fn builtin_length_misc(func : BuiltinFunction) -> Int32 {
  match func {
    FunctionCall => 1
    FunctionApply => 2
    FunctionBind => 1
    FunctionToString => 0
    FunctionProtoLineNumber => 0
    FunctionProtoColumnNumber => 0
    FunctionSymbolHasInstance => 1
    FunctionConstructor => 1
    Escape => 1
    Unescape => 1
    SpeciesGetter => 0
    WorkerConstructor => 1
    WorkerPostMessage => 1
    StdSprintf => 1
    StdLoadScript => 1
    StdTmpfile => 0
    StdOpen => 2
    StdLoadFile => 1
    StdPopen => 2
    StdParseExtJSON => 1
    StdFdopen => 2
    StdGc => 0
    Print => 1
    _ => 0
  }
}
