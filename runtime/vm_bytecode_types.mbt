///|
#derive(Debug, Eq, ToJson)
#warnings("-unused_constructor")
enum BytecodeOp {
  Nop
  Pop
  Dup
  Dup2
  Swap
  PushI32
  PushConst
  PushTrue
  PushFalse
  PushNull
  PushUndefined
  GetName
  TypeofName
  BindName
  AssignName
  AssignNameNoName
  BindNameTarget
  GetNameFromTarget
  AssignFromTarget
  PopTarget
  SetAnonName
  VarInitName
  InitName
  InitConstName
  GetProp
  SetProp
  GetElem
  GetElemRef
  SetElem
  GetPrivate
  SetPrivate
  DeleteName
  DeleteProp
  DeleteElem
  NewObject
  InitProp
  InitPropNamed
  InitPropComputed
  InitPropComputedNamed
  InitMethod
  InitMethodComputed
  InitGetter
  InitGetterComputed
  InitSetter
  InitSetterComputed
  ObjectSpread
  SetProto
  NewArray
  ArrayPush
  ArrayPushHole
  ArraySpread
  UpdateNamePrefixInc
  UpdateNamePrefixDec
  UpdateNamePostfixInc
  UpdateNamePostfixDec
  UpdatePropPrefixInc
  UpdatePropPrefixDec
  UpdatePropPostfixInc
  UpdatePropPostfixDec
  UpdatePrivatePrefixInc
  UpdatePrivatePrefixDec
  UpdatePrivatePostfixInc
  UpdatePrivatePostfixDec
  UpdateElemPrefixInc
  UpdateElemPrefixDec
  UpdateElemPostfixInc
  UpdateElemPostfixDec
  ForInInit
  ForInNext
  ForInEnd
  ForOfInit
  ForAwaitInit
  ForOfNext
  ForOfClose
  GetCallRef
  NewFunction
  NewClass
  OptionalChain
  OptionalChainCallRef
  DeleteOptionalChain
  TaggedTemplate
  SuperMember
  SuperMemberCall
  SuperCall
  SuperCallArgs
  CheckSuperThis
  SuperSetProp
  SuperSetElem
  SuperGetElem
  SuperUpdate
  AssignOpEval
  DeleteSuper
  PrivateIn
  AssignArray
  AssignObject
  AssignInvalid
  AssignForInExpr
  VarDeclArray
  VarDeclObject
  DeclareBinding
  ThrowSyntaxError
  ThrowReferenceError
  ThrowTypeError
  NewTarget
  ImportMeta
  NewRegexp
  Unary
  Binary
  ToStringStrict
  ToPropertyKey
  Call
  CallArgs
  New
  NewArgs
  CallWithThis
  CallWithThisArgs
  CallWithThisEval
  CallWithThisEvalArgs
  EnterWithEnv
  EnterBlockEnv
  EnterTry
  LeaveTry
  UpdateTryLast
  PushTryLast
  PopTryLast
  MarkCatchEnv
  EnterFinally
  LeaveFinally
  SetFinallyCode
  SetFinallyValue
  GetFinallyCode
  PushFinallyValue
  PopEnv
  FunctionDecl
  Await
  Yield
  YieldStar
  Throw
  Jmp
  JmpIfTrue
  JmpIfFalse
  JmpIfNullish
  ReturnNoAwait
  Return
}

///|
#derive(Debug, Eq, ToJson)
#warnings("-unused_constructor")
enum BytecodeInstr {
  Op(BytecodeOp)
  I32(BytecodeOp, Int32)
  Const(BytecodeOp, Int32)
}

///|
#derive(Debug, Eq, ToJson)
struct BytecodeDebug {
  filename : String?
  source_len : Int32
  pc2line : Array[(Int32, Int32)]
}

///|
#derive(Debug, Eq, ToJson)
struct TaggedTemplateDef {
  callee : @engine.Expr
  parts : @engine.TemplateParts
  exprs : Array[@engine.Expr]
}

///|
#derive(Debug, Eq, ToJson)
struct BytecodeClassDef {
  class_def : @engine.ClassDef
  name_hint : String?
}

///|
#derive(Debug, Eq, ToJson)
struct SuperMemberDef {
  key : @engine.MemberKey
}

///|
#derive(Debug, Eq, ToJson)
struct SuperMemberCallDef {
  key : @engine.MemberKey
  args : Array[@engine.Expr]
}

///|
#derive(Debug, Eq, ToJson)
struct SuperUpdateDef {
  op : @engine.UpdateOp
  kind : @engine.UpdateKind
  key : @engine.MemberKey
}

///|
#derive(Debug, Eq, ToJson)
struct SuperDeleteDef {
  key : @engine.MemberKey
}

///|
#derive(Debug, Eq, ToJson)
struct AssignArrayDef {
  pattern : Array[@engine.ArrayPatternElem]
  rhs : @engine.Expr
}

///|
#derive(Debug, Eq, ToJson)
struct AssignObjectDef {
  pattern : Array[@engine.ObjectPatternElem]
  rhs : @engine.Expr
}

///|
#derive(Debug, Eq, ToJson)
struct AssignInvalidDef {
  lhs : @engine.Expr
  offset : Int32
}

///|
#derive(Debug, Eq, ToJson)
struct AssignForInDef {
  expr : @engine.Expr
}

///|
#derive(Debug, Eq, ToJson)
struct YieldStarDef {
  expr : @engine.Expr
}

///|
#derive(Debug, Eq, ToJson)
struct VarDeclArrayDef {
  kind : @engine.VarKind
  pattern : Array[@engine.ArrayPatternElem]
}

///|
#derive(Debug, Eq, ToJson)
struct VarDeclObjectDef {
  kind : @engine.VarKind
  pattern : Array[@engine.ObjectPatternElem]
}

///|
#derive(Debug, Eq, ToJson)
struct DeclareBindingDef {
  binding : @engine.VarBinding
}

///|
#derive(Debug, Eq, ToJson)
struct BlockEnvDef {
  func_indices : Array[Int32]
  lex_bindings : Array[@engine.VarBinding]
  class_names : Array[String]
}

///|
priv struct FinallyResumeEntry {
  code : Int32
  targets : Array[Int32]
  close_for_of : Int32
  pop_env : Int32
  restore_value : Bool
}

///|
priv struct FinallyContext {
  jump_indices : Array[Int32]
  dispatch_jump_indices : Array[Int32]
  resume_entries : Array[FinallyResumeEntry]
  mut next_code : Int32
  normal_restore : Bool
}

///|
#derive(Debug, ToJson)
struct BytecodeFunction {
  code : Array[BytecodeInstr]
  cpool : Array[Value]
  func_pool : Array[@engine.FunctionDef]
  class_pool : Array[BytecodeClassDef]
  tagged_template_pool : Array[TaggedTemplateDef]
  super_member_pool : Array[SuperMemberDef]
  super_member_call_pool : Array[SuperMemberCallDef]
  super_update_pool : Array[SuperUpdateDef]
  super_delete_pool : Array[SuperDeleteDef]
  assign_array_pool : Array[AssignArrayDef]
  assign_object_pool : Array[AssignObjectDef]
  assign_invalid_pool : Array[AssignInvalidDef]
  assign_for_in_pool : Array[AssignForInDef]
  yield_star_pool : Array[YieldStarDef]
  var_decl_array_pool : Array[VarDeclArrayDef]
  var_decl_object_pool : Array[VarDeclObjectDef]
  declare_binding_pool : Array[DeclareBindingDef]
  block_env_pool : Array[BlockEnvDef]
  finally_pc_pool : Array[(Int32, Int32, Int32)]
  arg_count : Int32
  var_count : Int32
  stack_size : Int32
  debug : BytecodeDebug
}

///|
priv struct BytecodeBuilder {
  code : Array[BytecodeInstr]
  cpool : Array[Value]
  func_pool : Array[@engine.FunctionDef]
  class_pool : Array[BytecodeClassDef]
  tagged_template_pool : Array[TaggedTemplateDef]
  super_member_pool : Array[SuperMemberDef]
  super_member_call_pool : Array[SuperMemberCallDef]
  super_update_pool : Array[SuperUpdateDef]
  super_delete_pool : Array[SuperDeleteDef]
  assign_array_pool : Array[AssignArrayDef]
  assign_object_pool : Array[AssignObjectDef]
  assign_invalid_pool : Array[AssignInvalidDef]
  assign_for_in_pool : Array[AssignForInDef]
  yield_star_pool : Array[YieldStarDef]
  var_decl_array_pool : Array[VarDeclArrayDef]
  var_decl_object_pool : Array[VarDeclObjectDef]
  declare_binding_pool : Array[DeclareBindingDef]
  block_env_pool : Array[BlockEnvDef]
  finally_pc_pool : Array[(Int32, Int32, Int32)]
  mut allow_return : Bool
  mut allow_yield : Bool
  mut allow_await : Bool
  mut max_stack : Int32
  mut stack_size : Int32
  mut block_env_depth : Int32
  mut try_depth : Int32
  mut try_stack_depth : Int32
  try_body_base_depths : Array[Int32]
  finally_stack : Array[FinallyContext]
  finally_body_scopes : Array[(Int32, Int32)]
}

///|
fn bytecode_builder_new() -> BytecodeBuilder {
  {
    code: [],
    cpool: [],
    func_pool: [],
    class_pool: [],
    tagged_template_pool: [],
    super_member_pool: [],
    super_member_call_pool: [],
    super_update_pool: [],
    super_delete_pool: [],
    assign_array_pool: [],
    assign_object_pool: [],
    assign_invalid_pool: [],
    assign_for_in_pool: [],
    yield_star_pool: [],
    var_decl_array_pool: [],
    var_decl_object_pool: [],
    declare_binding_pool: [],
    block_env_pool: [],
    finally_pc_pool: [],
    allow_return: false,
    allow_yield: false,
    allow_await: false,
    max_stack: 0,
    stack_size: 0,
    block_env_depth: 0,
    try_depth: 0,
    try_stack_depth: 0,
    try_body_base_depths: [],
    finally_stack: [],
    finally_body_scopes: [],
  }
}

///|
fn bytecode_add_const(builder : BytecodeBuilder, value : Value) -> Int32 {
  let index = builder.cpool.length()
  builder.cpool.push(value)
  index
}

///|
fn bytecode_add_func(
  builder : BytecodeBuilder,
  func_def : @engine.FunctionDef,
) -> Int32 {
  let index = builder.func_pool.length()
  builder.func_pool.push(func_def)
  index
}

///|
fn bytecode_add_class(
  builder : BytecodeBuilder,
  class_def : @engine.ClassDef,
  name_hint~ : String? = None,
) -> Int32 {
  let index = builder.class_pool.length()
  builder.class_pool.push({ class_def, name_hint, })
  index
}

///|

///|
fn bytecode_add_tagged_template(
  builder : BytecodeBuilder,
  callee : @engine.Expr,
  parts : @engine.TemplateParts,
  exprs : Array[@engine.Expr],
) -> Int32 {
  let index = builder.tagged_template_pool.length()
  builder.tagged_template_pool.push({ callee, parts, exprs, })
  index
}

///|
fn bytecode_add_super_member(
  builder : BytecodeBuilder,
  key : @engine.MemberKey,
) -> Int32 {
  let index = builder.super_member_pool.length()
  builder.super_member_pool.push({ key, })
  index
}

///|
fn bytecode_add_super_member_call(
  builder : BytecodeBuilder,
  key : @engine.MemberKey,
  args : Array[@engine.Expr],
) -> Int32 {
  let index = builder.super_member_call_pool.length()
  builder.super_member_call_pool.push({ key, args, })
  index
}

///|
fn bytecode_add_super_update(
  builder : BytecodeBuilder,
  op : @engine.UpdateOp,
  kind : @engine.UpdateKind,
  key : @engine.MemberKey,
) -> Int32 {
  let index = builder.super_update_pool.length()
  builder.super_update_pool.push({ op, kind, key, })
  index
}

///|
fn bytecode_add_super_delete(
  builder : BytecodeBuilder,
  key : @engine.MemberKey,
) -> Int32 {
  let index = builder.super_delete_pool.length()
  builder.super_delete_pool.push({ key, })
  index
}

///|
fn bytecode_add_assign_array(
  builder : BytecodeBuilder,
  pattern : Array[@engine.ArrayPatternElem],
  rhs : @engine.Expr,
) -> Int32 {
  let index = builder.assign_array_pool.length()
  builder.assign_array_pool.push({ pattern, rhs, })
  index
}

///|
fn bytecode_add_assign_object(
  builder : BytecodeBuilder,
  pattern : Array[@engine.ObjectPatternElem],
  rhs : @engine.Expr,
) -> Int32 {
  let index = builder.assign_object_pool.length()
  builder.assign_object_pool.push({ pattern, rhs, })
  index
}

///|
fn bytecode_add_assign_invalid(
  builder : BytecodeBuilder,
  lhs : @engine.Expr,
  offset : Int32,
) -> Int32 {
  let index = builder.assign_invalid_pool.length()
  builder.assign_invalid_pool.push({ lhs, offset, })
  index
}

///|
fn bytecode_add_assign_for_in(
  builder : BytecodeBuilder,
  expr : @engine.Expr,
) -> Int32 {
  let index = builder.assign_for_in_pool.length()
  builder.assign_for_in_pool.push({ expr, })
  index
}

///|
fn bytecode_add_yield_star(
  builder : BytecodeBuilder,
  expr : @engine.Expr,
) -> Int32 {
  let index = builder.yield_star_pool.length()
  builder.yield_star_pool.push({ expr, })
  index
}

///|
fn bytecode_add_var_decl_array(
  builder : BytecodeBuilder,
  kind : @engine.VarKind,
  pattern : Array[@engine.ArrayPatternElem],
) -> Int32 {
  let index = builder.var_decl_array_pool.length()
  builder.var_decl_array_pool.push({ kind, pattern, })
  index
}

///|
fn bytecode_add_var_decl_object(
  builder : BytecodeBuilder,
  kind : @engine.VarKind,
  pattern : Array[@engine.ObjectPatternElem],
) -> Int32 {
  let index = builder.var_decl_object_pool.length()
  builder.var_decl_object_pool.push({ kind, pattern, })
  index
}

///|
fn bytecode_add_declare_binding(
  builder : BytecodeBuilder,
  binding : @engine.VarBinding,
) -> Int32 {
  let index = builder.declare_binding_pool.length()
  builder.declare_binding_pool.push({ binding, })
  index
}

///|
fn bytecode_add_block_env(
  builder : BytecodeBuilder,
  def : BlockEnvDef,
) -> Int32 {
  let index = builder.block_env_pool.length()
  builder.block_env_pool.push(def)
  index
}

///|
fn bytecode_adjust_stack(builder : BytecodeBuilder, delta : Int32) -> Unit {
  let next = builder.stack_size + delta
  builder.stack_size = if next < 0 { 0 } else { next }
  if builder.stack_size > builder.max_stack {
    builder.max_stack = builder.stack_size
  }
}

///|
fn bytecode_emit(builder : BytecodeBuilder, instr : BytecodeInstr) -> Unit {
  match instr {
    Op(op) =>
      match op {
        PushTrue
        | PushFalse
        | PushNull
        | PushUndefined
        | NewTarget
        | ImportMeta
        | NewObject
        | PushTryLast
        | GetFinallyCode
        | PushFinallyValue
        | SuperCall => bytecode_adjust_stack(builder, 1)
        Pop => bytecode_adjust_stack(builder, -1)
        Dup => bytecode_adjust_stack(builder, 1)
        Dup2 => bytecode_adjust_stack(builder, 2)
        SetFinallyValue => bytecode_adjust_stack(builder, -1)
        GetElem => bytecode_adjust_stack(builder, -1)
        GetElemRef => bytecode_adjust_stack(builder, 1)
        SetElem => bytecode_adjust_stack(builder, -2)
        DeleteElem => bytecode_adjust_stack(builder, -1)
        ArrayPush | ArraySpread | ObjectSpread | SetProto =>
          bytecode_adjust_stack(builder, -1)
        SuperSetElem => bytecode_adjust_stack(builder, -1)
        SuperGetElem => ()
        InitPropComputed
        | InitPropComputedNamed
        | InitMethodComputed
        | InitGetterComputed
        | InitSetterComputed => bytecode_adjust_stack(builder, -2)
        CallArgs => bytecode_adjust_stack(builder, -1)
        NewArgs => bytecode_adjust_stack(builder, -1)
        CallWithThisArgs | CallWithThisEvalArgs =>
          bytecode_adjust_stack(builder, -2)
        SuperCallArgs => bytecode_adjust_stack(builder, -1)
        UpdateElemPrefixInc
        | UpdateElemPrefixDec
        | UpdateElemPostfixInc
        | UpdateElemPostfixDec => bytecode_adjust_stack(builder, -1)
        EnterWithEnv => bytecode_adjust_stack(builder, -1)
        ForInInit => bytecode_adjust_stack(builder, -1)
        ForAwaitInit => bytecode_adjust_stack(builder, -1)
        ForInNext => bytecode_adjust_stack(builder, 1)
        ForOfInit => bytecode_adjust_stack(builder, -1)
        ForOfNext => bytecode_adjust_stack(builder, 2)
        Return | ReturnNoAwait => bytecode_adjust_stack(builder, -1)
        Throw => bytecode_adjust_stack(builder, -1)
        _ => ()
      }
    I32(op, value) =>
      match op {
        PushI32 => bytecode_adjust_stack(builder, 1)
        Unary => ()
        Binary => bytecode_adjust_stack(builder, -1)
        Call => bytecode_adjust_stack(builder, -value)
        New => bytecode_adjust_stack(builder, -value)
        CallWithThis | CallWithThisEval =>
          bytecode_adjust_stack(builder, -value - 1)
        PopEnv => ()
        NewRegexp => bytecode_adjust_stack(builder, -1)
        NewArray => bytecode_adjust_stack(builder, -value + 1)
        ArrayPushHole => ()
        Jmp | JmpIfTrue | JmpIfFalse | JmpIfNullish => ()
        _ => ()
      }
    Const(op, _) =>
      match op {
        PushConst
        | GetName
        | TypeofName
        | GetNameFromTarget
        | UpdateNamePrefixInc
        | UpdateNamePrefixDec
        | UpdateNamePostfixInc
        | UpdateNamePostfixDec
        | DeleteName
        | DeleteSuper
        | NewFunction
        | NewClass
        | OptionalChain
        | DeleteOptionalChain
        | TaggedTemplate
        | SuperMember
        | SuperCall
        | SuperUpdate
        | AssignArray
        | AssignObject
        | AssignInvalid
        | YieldStar => bytecode_adjust_stack(builder, 1)
        SuperMemberCall => bytecode_adjust_stack(builder, 2)
        AssignOpEval => bytecode_adjust_stack(builder, 1)
        EnterBlockEnv => ()
        VarInitName
        | InitName
        | InitConstName
        | AssignForInExpr
        | VarDeclArray
        | VarDeclObject => bytecode_adjust_stack(builder, -1)
        SetProp
        | InitProp
        | InitPropNamed
        | InitMethod
        | InitGetter
        | InitSetter
        | SetPrivate => bytecode_adjust_stack(builder, -1)
        GetProp => ()
        GetCallRef => bytecode_adjust_stack(builder, 2)
        OptionalChainCallRef => bytecode_adjust_stack(builder, 2)
        _ => ()
      }
  }
  builder.code.push(instr)
}

///|
fn bytecode_finish(
  builder : BytecodeBuilder,
  arg_count : Int32,
  var_count : Int32,
  debug : BytecodeDebug,
) -> BytecodeFunction {
  {
    code: builder.code,
    cpool: builder.cpool,
    func_pool: builder.func_pool,
    class_pool: builder.class_pool,
    tagged_template_pool: builder.tagged_template_pool,
    super_member_pool: builder.super_member_pool,
    super_member_call_pool: builder.super_member_call_pool,
    super_update_pool: builder.super_update_pool,
    super_delete_pool: builder.super_delete_pool,
    assign_array_pool: builder.assign_array_pool,
    assign_object_pool: builder.assign_object_pool,
    assign_invalid_pool: builder.assign_invalid_pool,
    assign_for_in_pool: builder.assign_for_in_pool,
    yield_star_pool: builder.yield_star_pool,
    var_decl_array_pool: builder.var_decl_array_pool,
    var_decl_object_pool: builder.var_decl_object_pool,
    declare_binding_pool: builder.declare_binding_pool,
    block_env_pool: builder.block_env_pool,
    finally_pc_pool: builder.finally_pc_pool,
    arg_count,
    var_count,
    stack_size: builder.max_stack,
    debug,
  }
}

///|
fn bytecode_current_pc(builder : BytecodeBuilder) -> Int32 {
  builder.code.length()
}

///|
fn bytecode_emit_jump(builder : BytecodeBuilder, op : BytecodeOp) -> Int32 {
  let index = builder.code.length()
  bytecode_emit(builder, I32(op, -1))
  index
}

///|
fn bytecode_patch_jump(
  builder : BytecodeBuilder,
  instr_index : Int32,
  target : Int32,
) -> Unit {
  if instr_index < 0 || instr_index >= builder.code.length() {
    return
  }
  match builder.code[instr_index] {
    I32(op, _) => builder.code[instr_index] = I32(op, target)
    _ => ()
  }
}

///|
fn bytecode_unary_op_code(op : @engine.UnaryOp) -> Int32 {
  match op {
    Plus => 0
    Minus => 1
    BitNot => 2
    Not => 3
    Typeof => 4
    Void => 5
    Delete => 6
  }
}

///|
fn bytecode_binary_op_code(op : @engine.BinaryOp) -> Int32 {
  match op {
    Add => 0
    Sub => 1
    Mul => 2
    Div => 3
    Mod => 4
    Pow => 5
    Shl => 6
    Sar => 7
    Shr => 8
    Lt => 9
    Lte => 10
    Gt => 11
    Gte => 12
    In => 13
    Instanceof => 14
    Eq => 15
    Neq => 16
    StrictEq => 17
    StrictNeq => 18
    BitAnd => 19
    BitXor => 20
    BitOr => 21
    LogicalAnd => 22
    LogicalOr => 23
    Coalesce => 24
  }
}

///|
