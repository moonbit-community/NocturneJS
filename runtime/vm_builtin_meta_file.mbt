///|
fn builtin_name_file(func : BuiltinFunction) -> String {
  match func {
    FilePuts => "puts"
    FilePutByte => "putByte"
    FileSeek => "seek"
    FileTell => "tell"
    FileRead => "read"
    FileReadAsString => "readAsString"
    FileGetByte => "getByte"
    FileGetline => "getline"
    FileEof => "eof"
    FileClose => "close"
    _ => ""
  }
}

///|
fn builtin_length_file(func : BuiltinFunction) -> Int32 {
  match func {
    FilePuts => 1
    FilePutByte => 1
    FileSeek => 2
    FileTell => 0
    FileRead => 3
    FileReadAsString => 0
    FileGetByte => 0
    FileGetline => 0
    FileEof => 0
    FileClose => 0
    _ => 0
  }
}
