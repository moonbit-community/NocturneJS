///|
fn builtin_name_async_function(func : BuiltinFunction) -> String {
  match func {
    AsyncFunctionConstructor => "AsyncFunction"
    AsyncFunctionResolveFunction => ""
    _ => ""
  }
}

///|
fn builtin_length_async_function(func : BuiltinFunction) -> Int32 {
  match func {
    AsyncFunctionConstructor => 1
    AsyncFunctionResolveFunction => 1
    _ => 0
  }
}
