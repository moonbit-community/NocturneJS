///|
fn builtin_name_global(func : BuiltinFunction) -> String {
  match func {
    ParseInt => "parseInt"
    ParseFloat => "parseFloat"
    DecodeURI => "decodeURI"
    DecodeURIComponent => "decodeURIComponent"
    EncodeURI => "encodeURI"
    EncodeURIComponent => "encodeURIComponent"
    Eval => "eval"
    IsNaN => "isNaN"
    IsFinite => "isFinite"
    _ => ""
  }
}

///|
fn builtin_length_global(func : BuiltinFunction) -> Int32 {
  match func {
    ParseInt => 2
    ParseFloat => 1
    DecodeURI => 1
    DecodeURIComponent => 1
    EncodeURI => 1
    EncodeURIComponent => 1
    Eval => 1
    IsNaN => 1
    IsFinite => 1
    _ => 0
  }
}
