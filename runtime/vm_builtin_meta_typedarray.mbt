///|
fn builtin_name_typedarray(func : BuiltinFunction) -> String {
  match func {
    TypedArrayConstructor => "TypedArray"
    TypedArrayFrom => "from"
    TypedArrayOf => "of"
    TypedArrayGetLength => "get length"
    TypedArrayGetBuffer => "get buffer"
    TypedArrayGetByteLength => "get byteLength"
    TypedArrayGetByteOffset => "get byteOffset"
    TypedArrayGetToStringTag => "get [Symbol.toStringTag]"
    TypedArrayAt => "at"
    TypedArrayWith => "with"
    TypedArrayValues => "values"
    TypedArrayKeys => "keys"
    TypedArrayEntries => "entries"
    TypedArrayCopyWithin => "copyWithin"
    TypedArrayEvery => "every"
    TypedArraySome => "some"
    TypedArrayForEach => "forEach"
    TypedArrayMap => "map"
    TypedArrayFilter => "filter"
    TypedArrayReduce => "reduce"
    TypedArrayReduceRight => "reduceRight"
    TypedArrayFind => "find"
    TypedArrayFindIndex => "findIndex"
    TypedArrayFindLast => "findLast"
    TypedArrayFindLastIndex => "findLastIndex"
    TypedArrayReverse => "reverse"
    TypedArrayToReversed => "toReversed"
    TypedArraySlice => "slice"
    TypedArraySubarray => "subarray"
    TypedArraySort => "sort"
    TypedArrayToSorted => "toSorted"
    TypedArrayJoin => "join"
    TypedArrayToLocaleString => "toLocaleString"
    TypedArrayIndexOf => "indexOf"
    TypedArrayLastIndexOf => "lastIndexOf"
    TypedArrayIncludes => "includes"
    Uint8ArrayConstructor => "Uint8Array"
    Int8ArrayConstructor => "Int8Array"
    Uint8ClampedArrayConstructor => "Uint8ClampedArray"
    Uint16ArrayConstructor => "Uint16Array"
    Int16ArrayConstructor => "Int16Array"
    Uint32ArrayConstructor => "Uint32Array"
    Int32ArrayConstructor => "Int32Array"
    BigInt64ArrayConstructor => "BigInt64Array"
    BigUint64ArrayConstructor => "BigUint64Array"
    Float16ArrayConstructor => "Float16Array"
    Float32ArrayConstructor => "Float32Array"
    Float64ArrayConstructor => "Float64Array"
    TypedArraySet => "set"
    TypedArrayFill => "fill"
    _ => ""
  }
}

///|
fn builtin_length_typedarray(func : BuiltinFunction) -> Int32 {
  match func {
    TypedArrayConstructor => 0
    TypedArrayFrom => 1
    TypedArrayOf => 0
    TypedArrayGetLength => 0
    TypedArrayGetBuffer => 0
    TypedArrayGetByteLength => 0
    TypedArrayGetByteOffset => 0
    TypedArrayGetToStringTag => 0
    TypedArrayAt => 1
    TypedArrayWith => 2
    TypedArrayValues => 0
    TypedArrayKeys => 0
    TypedArrayEntries => 0
    TypedArrayCopyWithin => 2
    TypedArrayEvery => 1
    TypedArraySome => 1
    TypedArrayForEach => 1
    TypedArrayMap => 1
    TypedArrayFilter => 1
    TypedArrayReduce => 1
    TypedArrayReduceRight => 1
    TypedArrayFind => 1
    TypedArrayFindIndex => 1
    TypedArrayFindLast => 1
    TypedArrayFindLastIndex => 1
    TypedArrayReverse => 0
    TypedArrayToReversed => 0
    TypedArraySlice => 2
    TypedArraySubarray => 2
    TypedArraySort => 1
    TypedArrayToSorted => 1
    TypedArrayJoin => 1
    TypedArrayToLocaleString => 0
    TypedArrayIndexOf => 1
    TypedArrayLastIndexOf => 1
    TypedArrayIncludes => 1
    Uint8ArrayConstructor => 3
    Int8ArrayConstructor => 3
    Uint8ClampedArrayConstructor => 3
    Uint16ArrayConstructor => 3
    Int16ArrayConstructor => 3
    Uint32ArrayConstructor => 3
    Int32ArrayConstructor => 3
    BigInt64ArrayConstructor => 3
    BigUint64ArrayConstructor => 3
    Float16ArrayConstructor => 3
    Float32ArrayConstructor => 3
    Float64ArrayConstructor => 3
    TypedArraySet => 1
    TypedArrayFill => 1
    _ => 0
  }
}
