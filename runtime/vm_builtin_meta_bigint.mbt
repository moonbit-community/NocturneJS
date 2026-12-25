///|
fn builtin_name_bigint(func : BuiltinFunction) -> String {
  match func {
    BigIntConstructor => "BigInt"
    BigIntToString => "toString"
    BigIntValueOf => "valueOf"
    BigIntAsIntN => "asIntN"
    BigIntAsUintN => "asUintN"
    _ => ""
  }
}

///|
fn builtin_length_bigint(func : BuiltinFunction) -> Int32 {
  match func {
    BigIntConstructor => 1
    BigIntToString => 0
    BigIntValueOf => 0
    BigIntAsIntN => 2
    BigIntAsUintN => 2
    _ => 0
  }
}
