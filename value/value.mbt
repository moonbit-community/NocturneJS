///|
pub type SymbolValue = @runtime.SymbolValue

///|
pub type BuiltinValue = @runtime.BuiltinValue

///|
pub type FunctionValue = @runtime.FunctionValue

///|
pub type BoundFunctionValue = @runtime.BoundFunctionValue

///|
pub type ObjectValue = @runtime.ObjectValue

///|
pub type ArrayValue = @runtime.ArrayValue

///|
pub type ArgumentsValue = @runtime.ArgumentsValue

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
fn to_runtime(value : Value) -> @runtime.Value {
  match value {
    Undefined => @runtime.value_undefined()
    Null => @runtime.value_null()
    Bool(value) => @runtime.value_bool(value)
    Number(value) => @runtime.value_number(value)
    String(value) => @runtime.value_string(value)
    BigInt(value) => @runtime.value_bigint(value)
    Symbol(value) => @runtime.value_symbol(value)
    Builtin(value) => @runtime.value_builtin(value)
    Function(value) => @runtime.value_function(value)
    BoundFunction(value) => @runtime.value_bound_function(value)
    Object(value) => @runtime.value_object(value)
    Array(value) => @runtime.value_array(value)
    Arguments(value) => @runtime.value_arguments(value)
  }
}

///|
pub fn value_to_string(value : Value) -> String {
  @runtime.value_to_string(to_runtime(value))
}

///|
pub fn format_error(value : Value) -> String {
  @runtime.format_error(to_runtime(value))
}

///|
pub fn error_name(value : Value) -> String? {
  @runtime.error_name(to_runtime(value))
}
