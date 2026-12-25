///|
fn builtin_name_json(func : BuiltinFunction) -> String {
  match func {
    JsonStringify => "stringify"
    JsonParse => "parse"
    BjsonRead => "read"
    BjsonWrite => "write"
    _ => ""
  }
}

///|
fn builtin_length_json(func : BuiltinFunction) -> Int32 {
  match func {
    JsonStringify => 3
    JsonParse => 2
    BjsonRead => 4
    BjsonWrite => 2
    _ => 0
  }
}
