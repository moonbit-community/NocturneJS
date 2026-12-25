///|
fn builtin_name_generator(func : BuiltinFunction) -> String {
  match func {
    GeneratorFunctionConstructor => "GeneratorFunction"
    AsyncGeneratorFunctionConstructor => "AsyncGeneratorFunction"
    GeneratorNext => "next"
    GeneratorReturn => "return"
    GeneratorThrow => "throw"
    AsyncGeneratorNext => "next"
    AsyncGeneratorReturn => "return"
    AsyncGeneratorThrow => "throw"
    AsyncGeneratorResolveFunction => ""
    _ => ""
  }
}

///|
fn builtin_length_generator(func : BuiltinFunction) -> Int32 {
  match func {
    GeneratorFunctionConstructor => 1
    AsyncGeneratorFunctionConstructor => 1
    GeneratorNext => 1
    GeneratorReturn => 1
    GeneratorThrow => 1
    AsyncGeneratorNext => 1
    AsyncGeneratorReturn => 1
    AsyncGeneratorThrow => 1
    AsyncGeneratorResolveFunction => 1
    _ => 0
  }
}
