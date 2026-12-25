///|
fn builtin_name_collection(func : BuiltinFunction) -> String {
  match func {
    MapConstructor => "Map"
    MapGroupBy => "groupBy"
    MapGet => "get"
    MapGetOrInsert => "getOrInsert"
    MapGetOrInsertComputed => "getOrInsertComputed"
    MapSet => "set"
    MapHas => "has"
    MapDelete => "delete"
    MapClear => "clear"
    MapForEach => "forEach"
    MapSize => "get size"
    MapKeys => "keys"
    MapValues => "values"
    MapEntries => "entries"
    MapIteratorNext => "next"
    SetConstructor => "Set"
    SetAdd => "add"
    SetHas => "has"
    SetDelete => "delete"
    SetClear => "clear"
    SetForEach => "forEach"
    SetSize => "get size"
    SetValues => "values"
    SetEntries => "entries"
    SetIsDisjointFrom => "isDisjointFrom"
    SetIsSubsetOf => "isSubsetOf"
    SetIsSupersetOf => "isSupersetOf"
    SetIntersection => "intersection"
    SetDifference => "difference"
    SetSymmetricDifference => "symmetricDifference"
    SetUnion => "union"
    SetIteratorNext => "next"
    WeakMapConstructor => "WeakMap"
    WeakMapGet => "get"
    WeakMapGetOrInsert => "getOrInsert"
    WeakMapGetOrInsertComputed => "getOrInsertComputed"
    WeakMapSet => "set"
    WeakMapHas => "has"
    WeakMapDelete => "delete"
    WeakSetConstructor => "WeakSet"
    WeakSetAdd => "add"
    WeakSetHas => "has"
    WeakSetDelete => "delete"
    WeakRefConstructor => "WeakRef"
    WeakRefDeref => "deref"
    FinalizationRegistryConstructor => "FinalizationRegistry"
    FinalizationRegistryRegister => "register"
    FinalizationRegistryUnregister => "unregister"
    _ => ""
  }
}

///|
fn builtin_length_collection(func : BuiltinFunction) -> Int32 {
  match func {
    MapConstructor => 0
    MapGroupBy => 2
    MapGet => 1
    MapGetOrInsert => 2
    MapGetOrInsertComputed => 2
    MapSet => 2
    MapHas => 1
    MapDelete => 1
    MapClear => 0
    MapForEach => 1
    MapSize => 0
    MapKeys => 0
    MapValues => 0
    MapEntries => 0
    MapIteratorNext => 0
    SetConstructor => 0
    SetAdd => 1
    SetHas => 1
    SetDelete => 1
    SetClear => 0
    SetForEach => 1
    SetSize => 0
    SetValues => 0
    SetEntries => 0
    SetIsDisjointFrom => 1
    SetIsSubsetOf => 1
    SetIsSupersetOf => 1
    SetIntersection => 1
    SetDifference => 1
    SetSymmetricDifference => 1
    SetUnion => 1
    SetIteratorNext => 0
    WeakMapConstructor => 0
    WeakMapGet => 1
    WeakMapGetOrInsert => 2
    WeakMapGetOrInsertComputed => 2
    WeakMapSet => 2
    WeakMapHas => 1
    WeakMapDelete => 1
    WeakSetConstructor => 0
    WeakSetAdd => 1
    WeakSetHas => 1
    WeakSetDelete => 1
    WeakRefConstructor => 1
    WeakRefDeref => 0
    FinalizationRegistryConstructor => 1
    FinalizationRegistryRegister => 2
    FinalizationRegistryUnregister => 1
    _ => 0
  }
}
