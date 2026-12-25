///|
fn builtin_name_iterator(func : BuiltinFunction) -> String {
  match func {
    IteratorReturnSelf => "[Symbol.iterator]"
    AsyncIteratorReturnSelf => "[Symbol.asyncIterator]"
    AsyncFromSyncIteratorNext => "next"
    AsyncFromSyncIteratorReturn => "return"
    AsyncFromSyncIteratorThrow => "throw"
    AsyncFromSyncIteratorUnwrap => ""
    AsyncFromSyncIteratorCloseWrap => ""
    IteratorConstructor => "Iterator"
    IteratorFrom => "from"
    IteratorConcat => "concat"
    IteratorConcatNext => "next"
    IteratorConcatReturn => "return"
    IteratorWrapNext => "next"
    IteratorWrapReturn => "return"
    IteratorHelperNext => "next"
    IteratorHelperReturn => "return"
    IteratorDrop => "drop"
    IteratorFilter => "filter"
    IteratorFlatMap => "flatMap"
    IteratorMap => "map"
    IteratorTake => "take"
    IteratorEvery => "every"
    IteratorFind => "find"
    IteratorForEach => "forEach"
    IteratorSome => "some"
    IteratorReduce => "reduce"
    IteratorToArray => "toArray"
    IteratorConstructorGetter => "get constructor"
    IteratorConstructorSetter => "set constructor"
    IteratorToStringTagGetter => "get [Symbol.toStringTag]"
    IteratorToStringTagSetter => "set [Symbol.toStringTag]"
    _ => ""
  }
}

///|
fn builtin_length_iterator(func : BuiltinFunction) -> Int32 {
  match func {
    IteratorReturnSelf => 0
    AsyncIteratorReturnSelf => 0
    AsyncFromSyncIteratorNext => 1
    AsyncFromSyncIteratorReturn => 1
    AsyncFromSyncIteratorThrow => 1
    AsyncFromSyncIteratorUnwrap => 1
    AsyncFromSyncIteratorCloseWrap => 1
    IteratorConstructor => 0
    IteratorFrom => 1
    IteratorConcat => 0
    IteratorConcatNext => 0
    IteratorConcatReturn => 0
    IteratorWrapNext => 0
    IteratorWrapReturn => 0
    IteratorHelperNext => 0
    IteratorHelperReturn => 0
    IteratorDrop => 1
    IteratorFilter => 1
    IteratorFlatMap => 1
    IteratorMap => 1
    IteratorTake => 1
    IteratorEvery => 1
    IteratorFind => 1
    IteratorForEach => 1
    IteratorSome => 1
    IteratorReduce => 1
    IteratorToArray => 0
    IteratorConstructorGetter => 0
    IteratorConstructorSetter => 1
    IteratorToStringTagGetter => 0
    IteratorToStringTagSetter => 1
    _ => 0
  }
}
