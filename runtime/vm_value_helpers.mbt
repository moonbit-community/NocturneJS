///|
fn is_callable(value : Value) -> Bool {
  match value {
    Function(_) => true
    BoundFunction(_) => true
    Builtin(_) => true
    Object(obj) =>
      match obj.proxy_data {
        Some(data) => data.callable
        None => false
      }
    _ => false
  }
}

///|
fn is_constructor_builtin(kind : BuiltinFunction) -> Bool {
  match kind {
    ObjectConstructor => true
    ProxyConstructor => true
    ArrayConstructor => true
    FunctionConstructor => true
    GeneratorFunctionConstructor => true
    AsyncFunctionConstructor => true
    AsyncGeneratorFunctionConstructor => true
    StringConstructor => true
    NumberConstructor => true
    BooleanConstructor => true
    BigIntConstructor => true
    SymbolConstructor => true
    IteratorConstructor => true
    RegExpConstructor => true
    DateConstructor => true
    ArrayBufferConstructor => true
    SharedArrayBufferConstructor => true
    DataViewConstructor => true
    TypedArrayConstructor => true
    Uint8ArrayConstructor => true
    Int8ArrayConstructor => true
    Uint8ClampedArrayConstructor => true
    Uint16ArrayConstructor => true
    Int16ArrayConstructor => true
    Uint32ArrayConstructor => true
    Int32ArrayConstructor => true
    BigInt64ArrayConstructor => true
    BigUint64ArrayConstructor => true
    Float16ArrayConstructor => true
    Float32ArrayConstructor => true
    Float64ArrayConstructor => true
    MapConstructor => true
    SetConstructor => true
    WeakMapConstructor => true
    WeakSetConstructor => true
    WeakRefConstructor => true
    FinalizationRegistryConstructor => true
    PromiseConstructor => true
    WorkerConstructor => true
    ErrorConstructor => true
    AggregateErrorConstructor => true
    EvalErrorConstructor => true
    SyntaxErrorConstructor => true
    RangeErrorConstructor => true
    TypeErrorConstructor => true
    ReferenceErrorConstructor => true
    UriErrorConstructor => true
    _ => false
  }
}

///|
fn is_constructor_value(value : Value) -> Bool {
  match value {
    Function(func) => func.is_constructor
    BoundFunction(bound) => bound.is_constructor
    Builtin(builtin) => is_constructor_builtin(builtin.kind)
    Object(obj) =>
      match obj.proxy_data {
        Some(data) => data.constructable
        None => false
      }
    _ => false
  }
}

///|
fn function_realm_env(value : Value) -> Env? {
  match value {
    Function(func) => Some(func.env)
    BoundFunction(bound) => function_realm_env(bound.target)
    Builtin(builtin) =>
      match builtin.realm_env {
        Some(env) => Some(env)
        None => root_env()
      }
    Object(obj) =>
      match obj.proxy_data {
        Some(data) =>
          if data.handler is Null {
            None
          } else {
            function_realm_env(data.target)
          }
        None => None
      }
    _ => None
  }
}

///|
fn function_realm_env_checked(value : Value) -> Env raise {
  match value {
    Function(func) => func.env
    BoundFunction(bound) => function_realm_env_checked(bound.target)
    Builtin(builtin) =>
      match builtin.realm_env {
        Some(env) => env
        None =>
          match root_env() {
            Some(env) => env
            None => Env::new(None)
          }
      }
    Object(obj) =>
      match obj.proxy_data {
        Some(data) => {
          proxy_check_revoked(data)
          function_realm_env_checked(data.target)
        }
        None =>
          match root_env() {
            Some(env) => env
            None => Env::new(None)
          }
      }
    _ =>
      match root_env() {
        Some(env) => env
        None => Env::new(None)
      }
  }
}

///|
fn constructor_name(value : Value) -> String? {
  match value {
    Function(func) => func.name
    BoundFunction(bound) =>
      match props_get(bound.props, "name") {
        Some(prop) =>
          match prop.value {
            String(name) => Some(name)
            _ => None
          }
        None => None
      }
    Builtin(builtin) => Some(builtin_name(builtin.kind))
    _ => None
  }
}

///|
fn throw_not_constructor(value : Value) -> Value raise {
  match constructor_name(value) {
    Some(name) => throw_type_error("\{name} is not a constructor")
    None => throw_type_error("not a constructor")
  }
}

///|
fn is_object_like(value : Value) -> Bool {
  match value {
    Object(_) => true
    Function(_) => true
    BoundFunction(_) => true
    Builtin(_) => true
    Array(_) => true
    Arguments(_) => true
    _ => false
  }
}

///|
fn is_array_proto_object(obj : ObjectValue) -> Bool {
  match array_proto() {
    Some(proto) => proto.id == obj.id
    None => false
  }
}

///|
fn proxy_check_revoked(data : ProxyData) -> Unit raise {
  if data.handler is Null {
    let _ = throw_type_error("revoked proxy")
  }
}

///|
fn is_array_value(value : Value) -> Bool raise {
  match value {
    Array(arr) => arr.typed_array_data is None
    Object(obj) =>
      match obj.proxy_data {
        Some(data) => {
          proxy_check_revoked(data)
          is_array_value(data.target)
        }
        None => is_array_proto_object(obj)
      }
    _ => false
  }
}
