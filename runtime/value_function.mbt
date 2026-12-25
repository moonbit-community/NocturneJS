///|
pub struct ClassFieldRecord {
  is_private : Bool
  name : String
  display_name : String
  init : @engine.Expr?
}

///|
pub struct FunctionValue {
  name : String?
  mut source : String?
  source_root : String?
  source_path : String?
  line_number : Int32?
  column_number : Int32?
  local_name_binding : Bool
  params : Array[@engine.ParamBinding]
  param_inits : Array[@engine.Expr?]
  body : Array[@engine.Stmt]
  env : Env
  mut cached_param_env : Env?
  mut cached_param_env_busy : Bool
  mut fast_arrow_twoargs_cache : Bool?
  id : Int32
  props : Props
  mut proto : Value?
  mut home_object : Value?
  mut super_constructor : Value?
  mut instance_fields : Array[ClassFieldRecord]
  private_instance_fields : Array[(String, @engine.Expr?)]
  mut private_instance_props : Props
  mut is_constructor : Bool
  mut is_class_constructor : Bool
  mut is_default_constructor : Bool
  mut extensible : Bool
  is_strict : Bool
  is_generator : Bool
  is_async : Bool
  is_arrow : Bool
  mut in_class_field_init : Bool
}

///|
pub impl Debug for FunctionValue with fn to_repr(self) {
  let label = match self.name {
    Some(name) => "function \{name}"
    None => "function"
  }
  Repr::literal(label)
}

///|
pub impl ToJson for FunctionValue with fn to_json(self) {
  let label = match self.name {
    Some(name) => "function \{name}"
    None => "function"
  }
  Json::string(label)
}

///|
priv enum GenControl {
  Normal(Value)
  Return(Value)
  Break(String?, Value?)
  Continue(String?, Value?)
  Throw(Value)
}

///|
priv enum GenResume {
  Next(Value)
  Return(Value)
  Throw(Value)
}

///|
priv enum GenStep {
  Yield(Value, (GenResume) -> GenStep raise)
  Await(Value, (GenResume) -> GenStep raise)
  Done(GenControl)
}

///|
priv enum GeneratorState {
  SuspendedStart
  SuspendedYield
  Executing
  Completed
}

///|
priv enum AsyncGeneratorState {
  SuspendedStart
  SuspendedYield
  Executing
  AwaitingReturn
  Completed
}

///|
priv struct AsyncGeneratorRequest {
  resume_state : GenResume
  promise : Value
  resolve : Value
  reject : Value
}

///|
struct AsyncGeneratorData {
  mut state : AsyncGeneratorState
  mut queue_index : Int32
  queue : Array[AsyncGeneratorRequest]
}

///|
struct GeneratorData {
  mut state : GeneratorState
  env : Env
  func : FunctionValue
  mut next_step : (GenResume) -> GenStep raise
  roots : Array[Value]
}

///|
pub struct BoundFunctionValue {
  id : Int32
  mut target : Value
  mut bound_this : Value
  bound_args : Array[Value]
  props : Props
  mut proto : Value?
  is_constructor : Bool
  mut extensible : Bool
}

///|
pub impl Debug for BoundFunctionValue with fn to_repr(_) {
  Repr::literal("function")
}

///|
pub impl ToJson for BoundFunctionValue with fn to_json(self) {
  let _ = self
  Json::string("function")
}
