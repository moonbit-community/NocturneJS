///|
#derive(Debug, ToJson)
pub enum Value {
  Undefined
  Null
  Bool(Bool)
  Number(Double)
  String(String)
  BigInt(@bigint.BigInt)
  Symbol(SymbolValue)
  Builtin(BuiltinValue)
  Function(FunctionValue)
  BoundFunction(BoundFunctionValue)
  Object(ObjectValue)
  Array(ArrayValue)
  Arguments(ArgumentsValue)
}

///|
pub fn value_undefined() -> Value {
  Undefined
}

///|
pub fn value_null() -> Value {
  Null
}

///|
pub fn value_bool(value : Bool) -> Value {
  Bool(value)
}

///|
pub fn value_number(value : Double) -> Value {
  Number(value)
}

///|
pub fn value_string(value : String) -> Value {
  String(value)
}

///|
pub fn value_bigint(value : @bigint.BigInt) -> Value {
  BigInt(value)
}

///|
pub fn value_symbol(value : SymbolValue) -> Value {
  Symbol(value)
}

///|
pub fn value_builtin(value : BuiltinValue) -> Value {
  Builtin(value)
}

///|
pub fn value_function(value : FunctionValue) -> Value {
  Function(value)
}

///|
pub fn value_bound_function(value : BoundFunctionValue) -> Value {
  BoundFunction(value)
}

///|
pub fn value_object(value : ObjectValue) -> Value {
  Object(value)
}

///|
pub fn value_array(value : ArrayValue) -> Value {
  Array(value)
}

///|
pub fn value_arguments(value : ArgumentsValue) -> Value {
  Arguments(value)
}

///|
pub fn Value::undefined() -> Value {
  Undefined
}
