///|
fn builtin_name_error(func : BuiltinFunction) -> String {
  match func {
    ErrorToString => "toString"
    ErrorIsError => "isError"
    ErrorConstructor => "Error"
    AggregateErrorConstructor => "AggregateError"
    EvalErrorConstructor => "EvalError"
    SyntaxErrorConstructor => "SyntaxError"
    RangeErrorConstructor => "RangeError"
    TypeErrorConstructor => "TypeError"
    ReferenceErrorConstructor => "ReferenceError"
    UriErrorConstructor => "URIError"
    ThrowTypeError => ""
    _ => ""
  }
}

///|
fn builtin_length_error(func : BuiltinFunction) -> Int32 {
  match func {
    ErrorToString => 0
    ErrorIsError => 1
    ErrorConstructor => 1
    AggregateErrorConstructor => 2
    EvalErrorConstructor => 1
    SyntaxErrorConstructor => 1
    RangeErrorConstructor => 1
    TypeErrorConstructor => 1
    ReferenceErrorConstructor => 1
    UriErrorConstructor => 1
    ThrowTypeError => 0
    _ => 0
  }
}
