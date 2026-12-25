///|
fn builtin_name_object(func : BuiltinFunction) -> String {
  match func {
    ObjectConstructor => "Object"
    ProxyConstructor => "Proxy"
    ProxyRevocable => "revocable"
    ProxyRevoke => "revoke"
    ObjectDefineProperty => "defineProperty"
    ObjectDefineProperties => "defineProperties"
    ObjectGetOwnPropertyDescriptor => "getOwnPropertyDescriptor"
    ObjectGetOwnPropertyNames => "getOwnPropertyNames"
    ObjectGetOwnPropertySymbols => "getOwnPropertySymbols"
    ObjectGetPrototypeOf => "getPrototypeOf"
    ObjectSetPrototypeOf => "setPrototypeOf"
    ObjectCreate => "create"
    ObjectKeys => "keys"
    ObjectValues => "values"
    ObjectEntries => "entries"
    ObjectGroupBy => "groupBy"
    ObjectIs => "is"
    ObjectIsExtensible => "isExtensible"
    ObjectPreventExtensions => "preventExtensions"
    ObjectSeal => "seal"
    ObjectIsSealed => "isSealed"
    ObjectIsFrozen => "isFrozen"
    ObjectFreeze => "freeze"
    ObjectGetOwnPropertyDescriptors => "getOwnPropertyDescriptors"
    ObjectFromEntries => "fromEntries"
    ObjectAssign => "assign"
    ObjectHasOwn => "hasOwn"
    ObjectToString => "toString"
    ObjectToLocaleString => "toLocaleString"
    ObjectValueOf => "valueOf"
    ObjectHasOwnProperty => "hasOwnProperty"
    ObjectPropertyIsEnumerable => "propertyIsEnumerable"
    ObjectIsPrototypeOf => "isPrototypeOf"
    ObjectProtoGet => "get __proto__"
    ObjectProtoSet => "set __proto__"
    ObjectDefineGetter => "__defineGetter__"
    ObjectDefineSetter => "__defineSetter__"
    ObjectLookupGetter => "__lookupGetter__"
    ObjectLookupSetter => "__lookupSetter__"
    ReflectApply => "apply"
    ReflectConstruct => "construct"
    ReflectGet => "get"
    ReflectGetOwnPropertyDescriptor => "getOwnPropertyDescriptor"
    ReflectGetPrototypeOf => "getPrototypeOf"
    ReflectDefineProperty => "defineProperty"
    ReflectHas => "has"
    ReflectIsExtensible => "isExtensible"
    ReflectSet => "set"
    ReflectSetPrototypeOf => "setPrototypeOf"
    ReflectDeleteProperty => "deleteProperty"
    ReflectPreventExtensions => "preventExtensions"
    ReflectOwnKeys => "ownKeys"
    _ => ""
  }
}

///|
fn builtin_length_object(func : BuiltinFunction) -> Int32 {
  match func {
    ObjectConstructor => 1
    ProxyConstructor => 2
    ProxyRevocable => 2
    ProxyRevoke => 0
    ObjectDefineProperty => 3
    ObjectDefineProperties => 2
    ObjectGetOwnPropertyDescriptor => 2
    ObjectGetOwnPropertyNames => 1
    ObjectGetOwnPropertySymbols => 1
    ObjectGetPrototypeOf => 1
    ObjectSetPrototypeOf => 2
    ObjectCreate => 2
    ObjectKeys => 1
    ObjectValues => 1
    ObjectEntries => 1
    ObjectGroupBy => 2
    ObjectIs => 2
    ObjectIsExtensible => 1
    ObjectPreventExtensions => 1
    ObjectSeal => 1
    ObjectIsSealed => 1
    ObjectIsFrozen => 1
    ObjectFreeze => 1
    ObjectGetOwnPropertyDescriptors => 1
    ObjectFromEntries => 1
    ObjectAssign => 2
    ObjectHasOwn => 2
    ObjectToString => 0
    ObjectToLocaleString => 0
    ObjectValueOf => 0
    ObjectHasOwnProperty => 1
    ObjectPropertyIsEnumerable => 1
    ObjectIsPrototypeOf => 1
    ObjectProtoGet => 0
    ObjectProtoSet => 1
    ObjectDefineGetter => 2
    ObjectDefineSetter => 2
    ObjectLookupGetter => 1
    ObjectLookupSetter => 1
    ReflectApply => 3
    ReflectConstruct => 2
    ReflectGet => 2
    ReflectGetOwnPropertyDescriptor => 2
    ReflectGetPrototypeOf => 1
    ReflectDefineProperty => 3
    ReflectHas => 2
    ReflectIsExtensible => 1
    ReflectSet => 3
    ReflectSetPrototypeOf => 2
    ReflectDeleteProperty => 2
    ReflectPreventExtensions => 1
    ReflectOwnKeys => 1
    _ => 0
  }
}
