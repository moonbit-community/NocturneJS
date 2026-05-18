///|
fn call_builtin_typedarray(
  builtin : BuiltinValue,
  args : Array[Value],
) -> Value raise {
  match builtin.kind {
    TypedArrayFrom => {
      let this_value = match builtin.this_value {
        Some(value) => value
        None => Undefined
      }
      typed_array_from_value(this_value, args)
    }
    TypedArrayOf => {
      let this_value = match builtin.this_value {
        Some(value) => value
        None => Undefined
      }
      typed_array_of_value(this_value, args)
    }
    TypedArrayGetLength => typed_array_get_length_value(builtin.this_value)
    TypedArrayGetBuffer => typed_array_get_buffer_value(builtin.this_value)
    TypedArrayGetByteLength =>
      typed_array_get_byte_length_value(builtin.this_value)
    TypedArrayGetByteOffset =>
      typed_array_get_byte_offset_value(builtin.this_value)
    TypedArrayGetToStringTag =>
      typed_array_get_to_string_tag_value(builtin.this_value)
    TypedArrayAt => {
      let this_value = match builtin.this_value {
        Some(value) => value
        None => Undefined
      }
      typed_array_at_value(this_value, args)
    }
    TypedArrayWith => {
      let this_value = match builtin.this_value {
        Some(value) => value
        None => Undefined
      }
      typed_array_with_value(this_value, args)
    }
    TypedArrayValues => {
      let this_value = match builtin.this_value {
        Some(value) => value
        None => Undefined
      }
      typed_array_values_value(this_value)
    }
    TypedArrayKeys => {
      let this_value = match builtin.this_value {
        Some(value) => value
        None => Undefined
      }
      typed_array_keys_value(this_value)
    }
    TypedArrayEntries => {
      let this_value = match builtin.this_value {
        Some(value) => value
        None => Undefined
      }
      typed_array_entries_value(this_value)
    }
    TypedArrayCopyWithin => {
      let this_value = match builtin.this_value {
        Some(value) => value
        None => Undefined
      }
      typed_array_copy_within_value(this_value, args)
    }
    TypedArrayEvery => {
      let this_value = match builtin.this_value {
        Some(value) => value
        None => Undefined
      }
      let callback = if args.is_empty() { Undefined } else { args[0] }
      let this_arg = if args.length() > 1 { args[1] } else { Undefined }
      typed_array_iterate_value(this_value, callback, this_arg, Every)
    }
    TypedArraySome => {
      let this_value = match builtin.this_value {
        Some(value) => value
        None => Undefined
      }
      let callback = if args.is_empty() { Undefined } else { args[0] }
      let this_arg = if args.length() > 1 { args[1] } else { Undefined }
      typed_array_iterate_value(this_value, callback, this_arg, SomeMatch)
    }
    TypedArrayForEach => {
      let this_value = match builtin.this_value {
        Some(value) => value
        None => Undefined
      }
      let callback = if args.is_empty() { Undefined } else { args[0] }
      let this_arg = if args.length() > 1 { args[1] } else { Undefined }
      typed_array_iterate_value(this_value, callback, this_arg, ForEach)
    }
    TypedArrayMap => {
      let this_value = match builtin.this_value {
        Some(value) => value
        None => Undefined
      }
      typed_array_map_value(this_value, args)
    }
    TypedArrayFilter => {
      let this_value = match builtin.this_value {
        Some(value) => value
        None => Undefined
      }
      typed_array_filter_value(this_value, args)
    }
    TypedArrayReduce => {
      let this_value = match builtin.this_value {
        Some(value) => value
        None => Undefined
      }
      typed_array_reduce_value(this_value, args, false)
    }
    TypedArrayReduceRight => {
      let this_value = match builtin.this_value {
        Some(value) => value
        None => Undefined
      }
      typed_array_reduce_value(this_value, args, true)
    }
    TypedArrayFind => {
      let this_value = match builtin.this_value {
        Some(value) => value
        None => Undefined
      }
      typed_array_find_value(this_value, args, Find)
    }
    TypedArrayFindIndex => {
      let this_value = match builtin.this_value {
        Some(value) => value
        None => Undefined
      }
      typed_array_find_value(this_value, args, FindIndex)
    }
    TypedArrayFindLast => {
      let this_value = match builtin.this_value {
        Some(value) => value
        None => Undefined
      }
      typed_array_find_value(this_value, args, FindLast)
    }
    TypedArrayFindLastIndex => {
      let this_value = match builtin.this_value {
        Some(value) => value
        None => Undefined
      }
      typed_array_find_value(this_value, args, FindLastIndex)
    }
    TypedArrayReverse => {
      let this_value = match builtin.this_value {
        Some(value) => value
        None => Undefined
      }
      typed_array_reverse_value(this_value)
    }
    TypedArrayToReversed => {
      let this_value = match builtin.this_value {
        Some(value) => value
        None => Undefined
      }
      typed_array_to_reversed_value(this_value)
    }
    TypedArraySlice => {
      let this_value = match builtin.this_value {
        Some(value) => value
        None => Undefined
      }
      typed_array_slice_value(this_value, args)
    }
    TypedArraySubarray => {
      let this_value = match builtin.this_value {
        Some(value) => value
        None => Undefined
      }
      typed_array_subarray_value(this_value, args)
    }
    TypedArraySort => {
      let this_value = match builtin.this_value {
        Some(value) => value
        None => Undefined
      }
      typed_array_sort_value(this_value, args)
    }
    TypedArrayToSorted => {
      let this_value = match builtin.this_value {
        Some(value) => value
        None => Undefined
      }
      typed_array_to_sorted_value(this_value, args)
    }
    TypedArrayJoin => {
      let this_value = match builtin.this_value {
        Some(value) => value
        None => Undefined
      }
      String(typed_array_join_value(this_value, args))
    }
    TypedArrayToLocaleString => {
      let this_value = match builtin.this_value {
        Some(value) => value
        None => Undefined
      }
      String(typed_array_to_locale_string_value(this_value))
    }
    TypedArrayIndexOf => {
      let this_value = match builtin.this_value {
        Some(value) => value
        None => Undefined
      }
      typed_array_index_of_value(this_value, args)
    }
    TypedArrayLastIndexOf => {
      let this_value = match builtin.this_value {
        Some(value) => value
        None => Undefined
      }
      typed_array_last_index_of_value(this_value, args)
    }
    TypedArrayIncludes => {
      let this_value = match builtin.this_value {
        Some(value) => value
        None => Undefined
      }
      typed_array_includes_value(this_value, args)
    }
    TypedArraySet => {
      let this_value = match builtin.this_value {
        Some(value) => value
        None => Undefined
      }
      typed_array_set_value(this_value, args)
    }
    TypedArrayFill => {
      let this_value = match builtin.this_value {
        Some(value) => value
        None => Undefined
      }
      typed_array_fill_value(this_value, args)
    }
    TypedArrayConstructor => throw_type_error("cannot be called")
    Uint8ArrayConstructor => throw_type_error("constructor requires 'new'")
    Int8ArrayConstructor => throw_type_error("constructor requires 'new'")
    Uint8ClampedArrayConstructor =>
      throw_type_error("constructor requires 'new'")
    Uint16ArrayConstructor => throw_type_error("constructor requires 'new'")
    Int16ArrayConstructor => throw_type_error("constructor requires 'new'")
    Uint32ArrayConstructor => throw_type_error("constructor requires 'new'")
    Int32ArrayConstructor => throw_type_error("constructor requires 'new'")
    BigInt64ArrayConstructor => throw_type_error("constructor requires 'new'")
    BigUint64ArrayConstructor => throw_type_error("constructor requires 'new'")
    Float16ArrayConstructor => throw_type_error("constructor requires 'new'")
    Float32ArrayConstructor => throw_type_error("constructor requires 'new'")
    Float64ArrayConstructor => throw_type_error("constructor requires 'new'")
    _ => throw_type_error("invalid builtin")
  }
}
