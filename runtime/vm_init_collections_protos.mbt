///|
fn init_collection_protos(
  object_proto_obj : ObjectValue,
) -> (
  ObjectValue,
  Value,
  Value,
  ObjectValue,
  Value,
  Value,
  ObjectValue,
  Value,
  ObjectValue,
  Value,
  ObjectValue,
  Value,
  ObjectValue,
  Value,
) {
  let map_proto_value = new_object_value_with_proto(
    Some(Object(object_proto_obj)),
  )
  let map_proto_obj = match map_proto_value {
    Object(obj) => obj
    _ => new_object_struct(Some(Object(object_proto_obj)))
  }
  set_proto_ref(map_proto_ref, Some(map_proto_obj))
  props_set(
    map_proto_obj.props,
    "get",
    property_data_non_enum(new_builtin_value(MapGet)),
  )
  props_set(
    map_proto_obj.props,
    "getOrInsert",
    property_data_non_enum(new_builtin_value(MapGetOrInsert)),
  )
  props_set(
    map_proto_obj.props,
    "getOrInsertComputed",
    property_data_non_enum(new_builtin_value(MapGetOrInsertComputed)),
  )
  props_set(
    map_proto_obj.props,
    "set",
    property_data_non_enum(new_builtin_value(MapSet)),
  )
  props_set(
    map_proto_obj.props,
    "has",
    property_data_non_enum(new_builtin_value(MapHas)),
  )
  props_set(
    map_proto_obj.props,
    "delete",
    property_data_non_enum(new_builtin_value(MapDelete)),
  )
  props_set(
    map_proto_obj.props,
    "forEach",
    property_data_non_enum(new_builtin_value(MapForEach)),
  )
  props_set(
    map_proto_obj.props,
    "clear",
    property_data_non_enum(new_builtin_value(MapClear)),
  )
  let map_keys_func = new_builtin_value(MapKeys)
  let map_values_func = new_builtin_value(MapValues)
  let map_entries_func = new_builtin_value(MapEntries)
  props_set(map_proto_obj.props, "keys", property_data_non_enum(map_keys_func))
  props_set(
    map_proto_obj.props,
    "values",
    property_data_non_enum(map_values_func),
  )
  props_set(
    map_proto_obj.props,
    "entries",
    property_data_non_enum(map_entries_func),
  )
  match symbol_iterator_key() {
    Some(key) =>
      props_set(
        map_proto_obj.props,
        key,
        property_data_non_enum(map_entries_func),
      )
    None => ()
  }
  props_set(map_proto_obj.props, "size", {
    value: Undefined,
    writable: false,
    configurable: true,
    enumerable: false,
    getter: Some(new_builtin_value(MapSize)),
    setter: None,
  })
  let set_proto_value = new_object_value_with_proto(
    Some(Object(object_proto_obj)),
  )
  let set_proto_obj = match set_proto_value {
    Object(obj) => obj
    _ => new_object_struct(Some(Object(object_proto_obj)))
  }
  set_proto_ref(set_proto_ref_cell, Some(set_proto_obj))
  props_set(
    set_proto_obj.props,
    "add",
    property_data_non_enum(new_builtin_value(SetAdd)),
  )
  props_set(
    set_proto_obj.props,
    "has",
    property_data_non_enum(new_builtin_value(SetHas)),
  )
  props_set(
    set_proto_obj.props,
    "delete",
    property_data_non_enum(new_builtin_value(SetDelete)),
  )
  props_set(
    set_proto_obj.props,
    "clear",
    property_data_non_enum(new_builtin_value(SetClear)),
  )
  props_set(
    set_proto_obj.props,
    "forEach",
    property_data_non_enum(new_builtin_value(SetForEach)),
  )
  props_set(
    set_proto_obj.props,
    "isDisjointFrom",
    property_data_non_enum(new_builtin_value(SetIsDisjointFrom)),
  )
  props_set(
    set_proto_obj.props,
    "isSubsetOf",
    property_data_non_enum(new_builtin_value(SetIsSubsetOf)),
  )
  props_set(
    set_proto_obj.props,
    "isSupersetOf",
    property_data_non_enum(new_builtin_value(SetIsSupersetOf)),
  )
  props_set(
    set_proto_obj.props,
    "intersection",
    property_data_non_enum(new_builtin_value(SetIntersection)),
  )
  props_set(
    set_proto_obj.props,
    "difference",
    property_data_non_enum(new_builtin_value(SetDifference)),
  )
  props_set(
    set_proto_obj.props,
    "symmetricDifference",
    property_data_non_enum(new_builtin_value(SetSymmetricDifference)),
  )
  props_set(
    set_proto_obj.props,
    "union",
    property_data_non_enum(new_builtin_value(SetUnion)),
  )
  let set_values_func = new_builtin_value(SetValues)
  let set_entries_func = new_builtin_value(SetEntries)
  props_set(
    set_proto_obj.props,
    "values",
    property_data_non_enum(set_values_func),
  )
  props_set(
    set_proto_obj.props,
    "keys",
    property_data_non_enum(set_values_func),
  )
  props_set(
    set_proto_obj.props,
    "entries",
    property_data_non_enum(set_entries_func),
  )
  match symbol_iterator_key() {
    Some(key) =>
      props_set(
        set_proto_obj.props,
        key,
        property_data_non_enum(set_values_func),
      )
    None => ()
  }
  props_set(set_proto_obj.props, "size", {
    value: Undefined,
    writable: false,
    configurable: true,
    enumerable: false,
    getter: Some(new_builtin_value(SetSize)),
    setter: None,
  })
  let weakmap_proto_value = new_object_value_with_proto(
    Some(Object(object_proto_obj)),
  )
  let weakmap_proto_obj = match weakmap_proto_value {
    Object(obj) => obj
    _ => new_object_struct(Some(Object(object_proto_obj)))
  }
  set_proto_ref(weakmap_proto_ref, Some(weakmap_proto_obj))
  props_set(
    weakmap_proto_obj.props,
    "get",
    property_data_non_enum(new_builtin_value(WeakMapGet)),
  )
  props_set(
    weakmap_proto_obj.props,
    "getOrInsert",
    property_data_non_enum(new_builtin_value(WeakMapGetOrInsert)),
  )
  props_set(
    weakmap_proto_obj.props,
    "getOrInsertComputed",
    property_data_non_enum(new_builtin_value(WeakMapGetOrInsertComputed)),
  )
  props_set(
    weakmap_proto_obj.props,
    "set",
    property_data_non_enum(new_builtin_value(WeakMapSet)),
  )
  props_set(
    weakmap_proto_obj.props,
    "has",
    property_data_non_enum(new_builtin_value(WeakMapHas)),
  )
  props_set(
    weakmap_proto_obj.props,
    "delete",
    property_data_non_enum(new_builtin_value(WeakMapDelete)),
  )
  let weakset_proto_value = new_object_value_with_proto(
    Some(Object(object_proto_obj)),
  )
  let weakset_proto_obj = match weakset_proto_value {
    Object(obj) => obj
    _ => new_object_struct(Some(Object(object_proto_obj)))
  }
  set_proto_ref(weakset_proto_ref_cell, Some(weakset_proto_obj))
  props_set(
    weakset_proto_obj.props,
    "add",
    property_data_non_enum(new_builtin_value(WeakSetAdd)),
  )
  props_set(
    weakset_proto_obj.props,
    "has",
    property_data_non_enum(new_builtin_value(WeakSetHas)),
  )
  props_set(
    weakset_proto_obj.props,
    "delete",
    property_data_non_enum(new_builtin_value(WeakSetDelete)),
  )
  let weakref_proto_value = new_object_value_with_proto(
    Some(Object(object_proto_obj)),
  )
  let weakref_proto_obj = match weakref_proto_value {
    Object(obj) => obj
    _ => new_object_struct(Some(Object(object_proto_obj)))
  }
  set_proto_ref(weakref_proto_ref, Some(weakref_proto_obj))
  props_set(
    weakref_proto_obj.props,
    "deref",
    property_data_non_enum(new_builtin_value(WeakRefDeref)),
  )
  match symbol_to_string_tag_key() {
    Some(key) =>
      props_set(
        weakref_proto_obj.props,
        key,
        property_data_readonly(String("WeakRef")),
      )
    None => ()
  }
  let finreg_proto_value = new_object_value_with_proto(
    Some(Object(object_proto_obj)),
  )
  let finreg_proto_obj = match finreg_proto_value {
    Object(obj) => obj
    _ => new_object_struct(Some(Object(object_proto_obj)))
  }
  set_proto_ref(finreg_proto_ref, Some(finreg_proto_obj))
  props_set(
    finreg_proto_obj.props,
    "register",
    property_data_non_enum(new_builtin_value(FinalizationRegistryRegister)),
  )
  props_set(
    finreg_proto_obj.props,
    "unregister",
    property_data_non_enum(new_builtin_value(FinalizationRegistryUnregister)),
  )
  match symbol_to_string_tag_key() {
    Some(key) =>
      props_set(
        finreg_proto_obj.props,
        key,
        property_data_readonly(String("FinalizationRegistry")),
      )
    None => ()
  }
  (
    map_proto_obj, map_proto_value, map_entries_func, set_proto_obj, set_proto_value,
    set_values_func, weakmap_proto_obj, weakmap_proto_value, weakset_proto_obj, weakset_proto_value,
    weakref_proto_obj, weakref_proto_value, finreg_proto_obj, finreg_proto_value,
  )
}
