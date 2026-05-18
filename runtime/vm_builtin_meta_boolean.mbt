///|
fn builtin_name_boolean(func : BuiltinFunction) -> String {
  match func {
    BooleanConstructor => "Boolean"
    BooleanToString => "toString"
    BooleanValueOf => "valueOf"
    _ => ""
  }
}

///|
fn builtin_length_boolean(func : BuiltinFunction) -> Int {
  match func {
    BooleanConstructor => 1
    BooleanToString => 0
    BooleanValueOf => 0
    _ => 0
  }
}
