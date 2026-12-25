///|
fn builtin_name_symbol(func : BuiltinFunction) -> String {
  match func {
    SymbolConstructor => "Symbol"
    SymbolFor => "for"
    SymbolKeyFor => "keyFor"
    SymbolToString => "toString"
    SymbolValueOf => "valueOf"
    SymbolToPrimitive => "[Symbol.toPrimitive]"
    SymbolDescription => "description"
    _ => ""
  }
}

///|
fn builtin_length_symbol(func : BuiltinFunction) -> Int32 {
  match func {
    SymbolConstructor => 0
    SymbolFor => 1
    SymbolKeyFor => 1
    SymbolToString => 0
    SymbolValueOf => 0
    SymbolToPrimitive => 1
    SymbolDescription => 0
    _ => 0
  }
}
