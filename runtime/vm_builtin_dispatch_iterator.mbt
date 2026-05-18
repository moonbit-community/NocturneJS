///|
fn call_builtin_iterator(
  builtin : BuiltinValue,
  args : Array[Value],
) -> Value raise {
  match builtin.kind {
    IteratorReturnSelf => iterator_return_self(builtin.this_value)
    AsyncIteratorReturnSelf => iterator_return_self(builtin.this_value)
    AsyncFromSyncIteratorNext =>
      async_from_sync_iterator_step(
        builtin.this_value,
        args,
        async_from_sync_iter_kind_next,
      )
    AsyncFromSyncIteratorReturn =>
      async_from_sync_iterator_step(
        builtin.this_value,
        args,
        async_from_sync_iter_kind_return,
      )
    AsyncFromSyncIteratorThrow =>
      async_from_sync_iterator_step(
        builtin.this_value,
        args,
        async_from_sync_iter_kind_throw,
      )
    AsyncFromSyncIteratorUnwrap =>
      async_from_sync_iterator_unwrap(builtin, args)
    AsyncFromSyncIteratorCloseWrap =>
      async_from_sync_iterator_close_wrap(builtin, args)
    IteratorConstructor => throw_type_error("constructor requires 'new'")
    IteratorFrom =>
      iterator_from_value(if args.is_empty() { Undefined } else { args[0] })
    IteratorConcat => iterator_concat_value(args)
    IteratorConcatNext => iterator_concat_next(builtin.this_value)
    IteratorConcatReturn => iterator_concat_return(builtin.this_value)
    IteratorWrapNext => iterator_wrap_next(builtin.this_value)
    IteratorWrapReturn => iterator_wrap_return(builtin.this_value)
    IteratorHelperNext => iterator_helper_next(builtin.this_value)
    IteratorHelperReturn => iterator_helper_return(builtin.this_value)
    IteratorDrop =>
      iterator_helper_create(
        iterator_helper_kind_drop,
        builtin.this_value,
        args,
      )
    IteratorFilter =>
      iterator_helper_create(
        iterator_helper_kind_filter,
        builtin.this_value,
        args,
      )
    IteratorFlatMap =>
      iterator_helper_create(
        iterator_helper_kind_flat_map,
        builtin.this_value,
        args,
      )
    IteratorMap =>
      iterator_helper_create(iterator_helper_kind_map, builtin.this_value, args)
    IteratorTake =>
      iterator_helper_create(
        iterator_helper_kind_take,
        builtin.this_value,
        args,
      )
    IteratorEvery =>
      iterator_proto_iterate(
        iterator_proto_kind_every,
        builtin.this_value,
        args,
      )
    IteratorFind =>
      iterator_proto_iterate(iterator_proto_kind_find, builtin.this_value, args)
    IteratorForEach =>
      iterator_proto_iterate(
        iterator_proto_kind_for_each,
        builtin.this_value,
        args,
      )
    IteratorSome =>
      iterator_proto_iterate(iterator_proto_kind_some, builtin.this_value, args)
    IteratorReduce => iterator_proto_reduce(builtin.this_value, args)
    IteratorToArray => iterator_proto_to_array(builtin.this_value)
    IteratorConstructorGetter => iterator_constructor_getter(builtin.this_value)
    IteratorConstructorSetter =>
      iterator_constructor_setter(
        builtin.this_value,
        if args.is_empty() {
          Undefined
        } else {
          args[0]
        },
      )
    IteratorToStringTagGetter =>
      iterator_to_string_tag_getter(builtin.this_value)
    IteratorToStringTagSetter =>
      iterator_to_string_tag_setter(
        builtin.this_value,
        if args.is_empty() {
          Undefined
        } else {
          args[0]
        },
      )
    _ => throw_type_error("invalid builtin")
  }
}
