///|
fn builtin_name_number(func : BuiltinFunction) -> String {
  match func {
    NumberConstructor => "Number"
    NumberIsNaN => "isNaN"
    NumberIsFinite => "isFinite"
    NumberIsInteger => "isInteger"
    NumberIsSafeInteger => "isSafeInteger"
    NumberToString => "toString"
    NumberToLocaleString => "toLocaleString"
    NumberToFixed => "toFixed"
    NumberToExponential => "toExponential"
    NumberToPrecision => "toPrecision"
    NumberValueOf => "valueOf"
    _ => ""
  }
}

///|
fn builtin_length_number(func : BuiltinFunction) -> Int32 {
  match func {
    NumberConstructor => 1
    NumberIsNaN => 1
    NumberIsFinite => 1
    NumberIsInteger => 1
    NumberIsSafeInteger => 1
    NumberToString => 1
    NumberToLocaleString => 0
    NumberToFixed => 1
    NumberToExponential => 1
    NumberToPrecision => 1
    NumberValueOf => 0
    _ => 0
  }
}
