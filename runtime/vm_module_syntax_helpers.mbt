///|
fn expr_contains_yield(expr : @engine.Expr) -> Bool {
  match expr {
    Yield(_, _) => true
    Await(_, _) => true
    Unary(_, inner, _) => expr_contains_yield(inner)
    Update(_, inner, _, _) => expr_contains_yield(inner)
    New(callee, args) =>
      expr_contains_yield(callee) || expr_list_contains_yield(args)
    Binary(_, left, right, _) =>
      expr_contains_yield(left) || expr_contains_yield(right)
    PrivateIn(_, right, _) => expr_contains_yield(right)
    Conditional(test_expr, conseq, alt) =>
      expr_contains_yield(test_expr) ||
      expr_contains_yield(conseq) ||
      expr_contains_yield(alt)
    Sequence(exprs) => expr_list_contains_yield(exprs)
    Assign(_, rhs, _, _) => expr_contains_yield(rhs)
    AssignInvalid(lhs, rhs, _) =>
      expr_contains_yield(lhs) || expr_contains_yield(rhs)
    AssignArray(pattern, rhs) =>
      array_pattern_contains_yield(pattern) || expr_contains_yield(rhs)
    AssignObject(pattern, rhs) =>
      object_pattern_contains_yield(pattern) || expr_contains_yield(rhs)
    AssignOp(_, lhs, rhs, _) =>
      expr_contains_yield(lhs) || expr_contains_yield(rhs)
    AssignMember(obj, key, rhs, _) =>
      expr_contains_yield(obj) ||
      member_key_contains_yield(key) ||
      expr_contains_yield(rhs)
    Call(callee, args, _) =>
      expr_contains_yield(callee) || expr_list_contains_yield(args)
    Member(obj, key, _) =>
      expr_contains_yield(obj) || member_key_contains_yield(key)
    OptionalChain(base, segments) =>
      expr_contains_yield(base) || chain_segments_contain_yield(segments)
    TemplateLiteral(_, exprs) => expr_list_contains_yield(exprs)
    TaggedTemplate(callee, _, exprs) =>
      expr_contains_yield(callee) || expr_list_contains_yield(exprs)
    FunctionExpr(_) => false
    ClassExpr(class_def) => class_def_contains_yield(class_def)
    ObjectLiteral(props) => object_props_contain_yield(props)
    ArrayLiteral(elems) => expr_option_list_contains_yield(elems)
    Spread(expr) => expr_contains_yield(expr)
    Paren(expr) => expr_contains_yield(expr)
    _ => false
  }
}

///|
fn class_def_contains_yield(class_def : @engine.ClassDef) -> Bool {
  match class_def.name {
    Some(name) => if name == "yield" { return true }
    None => ()
  }
  match class_def.super_class {
    Some(expr) => if expr_contains_yield(expr) { return true }
    None => ()
  }
  for member_ in class_def.body {
    match member_ {
      Method(key, _, _) | Getter(key, _, _) | Setter(key, _, _) =>
        if obj_key_contains_yield(key) {
          return true
        }
      Field(key, init, _) => {
        if obj_key_contains_yield(key) {
          return true
        }
        match init {
          Some(value) => if expr_contains_yield(value) { return true }
          None => ()
        }
      }
      StaticBlock(stmts) => if stmts_contain_yield(stmts) { return true }
    }
  }
  false
}

///|
fn chain_segments_contain_yield(segments : Array[@engine.ChainSegment]) -> Bool {
  for segment in segments {
    match segment {
      Member(key, _, _) => if member_key_contains_yield(key) { return true }
      Call(args, _, _) => if expr_list_contains_yield(args) { return true }
    }
  }
  false
}

///|
fn array_pattern_contains_yield(
  pattern : Array[@engine.ArrayPatternElem],
) -> Bool {
  for elem in pattern {
    match elem {
      Bind(binding, default) => {
        if var_binding_contains_yield(binding) {
          return true
        }
        match default {
          Some(expr) => if expr_contains_yield(expr) { return true }
          None => ()
        }
      }
      Rest(binding) => if var_binding_contains_yield(binding) { return true }
      Hole => ()
    }
  }
  false
}

///|
fn object_pattern_contains_yield(
  pattern : Array[@engine.ObjectPatternElem],
) -> Bool {
  for elem in pattern {
    match elem {
      Bind(key, binding, default) => {
        if obj_key_contains_yield(key) {
          return true
        }
        if var_binding_contains_yield(binding) {
          return true
        }
        match default {
          Some(expr) => if expr_contains_yield(expr) { return true }
          None => ()
        }
      }
      Rest(binding) => if var_binding_contains_yield(binding) { return true }
    }
  }
  false
}

///|
fn var_binding_contains_yield(binding : @engine.VarBinding) -> Bool {
  match binding {
    Name(_) => false
    ArrayPattern(pattern) => array_pattern_contains_yield(pattern)
    ObjectPattern(pattern) => object_pattern_contains_yield(pattern)
    Target(expr) => expr_contains_yield(expr)
  }
}

///|
fn expr_list_contains_yield(exprs : Array[@engine.Expr]) -> Bool {
  for expr in exprs {
    if expr_contains_yield(expr) {
      return true
    }
  }
  false
}

///|
fn expr_option_list_contains_yield(exprs : Array[@engine.Expr?]) -> Bool {
  for expr in exprs {
    match expr {
      Some(value) => if expr_contains_yield(value) { return true }
      None => ()
    }
  }
  false
}

///|
fn member_key_contains_yield(key : @engine.MemberKey) -> Bool {
  match key {
    Ident(_) => false
    Private(_) => false
    Computed(expr) => expr_contains_yield(expr)
  }
}

///|
fn obj_key_contains_yield(key : @engine.ObjKey) -> Bool {
  match key {
    Computed(expr) => expr_contains_yield(expr)
    _ => false
  }
}

///|
fn object_props_contain_yield(props : Array[@engine.ObjectProp]) -> Bool {
  for prop in props {
    match prop {
      KeyValue(key, expr) =>
        if obj_key_contains_yield(key) || expr_contains_yield(expr) {
          return true
        }
      Method(key, _) => if obj_key_contains_yield(key) { return true }
      Shorthand(_) => ()
      Getter(key, _) => if obj_key_contains_yield(key) { return true }
      Setter(key, _) => if obj_key_contains_yield(key) { return true }
      Spread(expr) => if expr_contains_yield(expr) { return true }
    }
  }
  false
}

///|
fn stmt_contains_yield(stmt : @engine.Stmt) -> Bool {
  match stmt {
    ExprStmt(expr) => expr_contains_yield(expr)
    VarDecl(_, decls) => {
      for decl in decls {
        let (binding, init) = decl
        if var_binding_contains_yield(binding) {
          return true
        }
        match init {
          Some(expr) => if expr_contains_yield(expr) { return true }
          None => ()
        }
      }
      false
    }
    Block(stmts) => stmts_contain_yield(stmts)
    Label(_, body) => stmt_contains_yield(body)
    FunctionDecl(_) => false
    ClassDecl(class_def) => class_def_contains_yield(class_def)
    If(cond_expr, conseq, alt) =>
      if expr_contains_yield(cond_expr) || stmt_contains_yield(conseq) {
        true
      } else {
        match alt {
          Some(stmt) => stmt_contains_yield(stmt)
          None => false
        }
      }
    With(expr, body) => expr_contains_yield(expr) || stmt_contains_yield(body)
    While(cond_expr, body) =>
      expr_contains_yield(cond_expr) || stmt_contains_yield(body)
    For(init, test_expr, update_expr, body) => {
      let init_has_yield = for_init_contains_yield(init)
      let test_has_yield = match test_expr {
        Some(expr) => expr_contains_yield(expr)
        None => false
      }
      let update_has_yield = match update_expr {
        Some(expr) => expr_contains_yield(expr)
        None => false
      }
      init_has_yield ||
      test_has_yield ||
      update_has_yield ||
      stmt_contains_yield(body)
    }
    ForIn(init, expr, body) =>
      for_init_contains_yield(init) ||
      expr_contains_yield(expr) ||
      stmt_contains_yield(body)
    ForOf(init, expr, body) =>
      for_init_contains_yield(init) ||
      expr_contains_yield(expr) ||
      stmt_contains_yield(body)
    ForAwaitOf(_, _, _) => true
    DoWhile(body, cond_expr) =>
      stmt_contains_yield(body) || expr_contains_yield(cond_expr)
    Switch(discriminant, cases) => {
      if expr_contains_yield(discriminant) {
        return true
      }
      for clause in cases {
        match clause {
          Case(expr, body) =>
            if expr_contains_yield(expr) || stmts_contain_yield(body) {
              return true
            }
          Default(body) => if stmts_contain_yield(body) { return true }
        }
      }
      false
    }
    Throw(expr) => expr_contains_yield(expr)
    Try(try_body, catch_clause, finally_body) =>
      if stmt_contains_yield(try_body) {
        true
      } else {
        let catch_has_yield = match catch_clause {
          Some(clause) => stmt_contains_yield(clause.body)
          None => false
        }
        if catch_has_yield {
          true
        } else {
          match finally_body {
            Some(body) => stmt_contains_yield(body)
            None => false
          }
        }
      }
    Return(expr) =>
      match expr {
        Some(inner) => expr_contains_yield(inner)
        None => false
      }
    _ => false
  }
}

///|
fn for_init_contains_yield(init : @engine.ForInit) -> Bool {
  match init {
    None => false
    Var(_, decls) => {
      for decl in decls {
        let (binding, init) = decl
        if var_binding_contains_yield(binding) {
          return true
        }
        match init {
          Some(expr) => if expr_contains_yield(expr) { return true }
          None => ()
        }
      }
      false
    }
    Expr(expr) => expr_contains_yield(expr)
  }
}

///|
fn stmts_contain_yield(stmts : Array[@engine.Stmt]) -> Bool {
  for stmt in stmts {
    if stmt_contains_yield(stmt) {
      return true
    }
  }
  false
}

///|
fn expr_is_direct_eval(expr : @engine.Expr) -> Bool {
  match expr {
    Ident(name, _) => name == "eval"
    Paren(inner) => expr_is_direct_eval(inner)
    _ => false
  }
}

///|
fn expr_contains_function_like(expr : @engine.Expr) -> Bool {
  match expr {
    FunctionExpr(_) => true
    ClassExpr(_) => true
    Unary(_, inner, _) => expr_contains_function_like(inner)
    Update(_, inner, _, _) => expr_contains_function_like(inner)
    New(callee, args) =>
      expr_contains_function_like(callee) ||
      expr_list_contains_function_like(args)
    Binary(_, left, right, _) =>
      expr_contains_function_like(left) || expr_contains_function_like(right)
    PrivateIn(_, right, _) => expr_contains_function_like(right)
    Conditional(test_expr, conseq, alt) =>
      expr_contains_function_like(test_expr) ||
      expr_contains_function_like(conseq) ||
      expr_contains_function_like(alt)
    Sequence(exprs) => expr_list_contains_function_like(exprs)
    Assign(_, rhs, _, _) => expr_contains_function_like(rhs)
    AssignInvalid(lhs, rhs, _) =>
      expr_contains_function_like(lhs) || expr_contains_function_like(rhs)
    AssignArray(pattern, rhs) =>
      array_pattern_contains_function_like(pattern) ||
      expr_contains_function_like(rhs)
    AssignObject(pattern, rhs) =>
      object_pattern_contains_function_like(pattern) ||
      expr_contains_function_like(rhs)
    AssignOp(_, lhs, rhs, _) =>
      expr_contains_function_like(lhs) || expr_contains_function_like(rhs)
    AssignMember(obj, key, rhs, _) =>
      expr_contains_function_like(obj) ||
      member_key_contains_function_like(key) ||
      expr_contains_function_like(rhs)
    Call(callee, args, _) =>
      if expr_is_direct_eval(callee) {
        true
      } else {
        expr_contains_function_like(callee) ||
        expr_list_contains_function_like(args)
      }
    Member(obj, key, _) =>
      expr_contains_function_like(obj) || member_key_contains_function_like(key)
    OptionalChain(base, segments) =>
      expr_contains_function_like(base) ||
      chain_segments_contain_function_like(segments)
    TemplateLiteral(_, exprs) => expr_list_contains_function_like(exprs)
    TaggedTemplate(callee, _, exprs) =>
      expr_contains_function_like(callee) ||
      expr_list_contains_function_like(exprs)
    ObjectLiteral(props) => object_props_contain_function_like(props)
    ArrayLiteral(elems) => expr_option_list_contains_function_like(elems)
    Spread(expr) => expr_contains_function_like(expr)
    Paren(expr) => expr_contains_function_like(expr)
    _ => false
  }
}

///|
fn expr_list_contains_function_like(exprs : Array[@engine.Expr]) -> Bool {
  for expr in exprs {
    if expr_contains_function_like(expr) {
      return true
    }
  }
  false
}

///|
fn expr_option_list_contains_function_like(
  exprs : Array[@engine.Expr?],
) -> Bool {
  for expr in exprs {
    match expr {
      Some(value) => if expr_contains_function_like(value) { return true }
      None => ()
    }
  }
  false
}

///|
fn member_key_contains_function_like(key : @engine.MemberKey) -> Bool {
  match key {
    Ident(_) => false
    Private(_) => false
    Computed(expr) => expr_contains_function_like(expr)
  }
}

///|
fn obj_key_contains_function_like(key : @engine.ObjKey) -> Bool {
  match key {
    Computed(expr) => expr_contains_function_like(expr)
    _ => false
  }
}

///|
fn chain_segments_contain_function_like(
  segments : Array[@engine.ChainSegment],
) -> Bool {
  for segment in segments {
    match segment {
      Member(key, _, _) =>
        if member_key_contains_function_like(key) {
          return true
        }
      Call(args, _, _) =>
        if expr_list_contains_function_like(args) {
          return true
        }
    }
  }
  false
}

///|
fn object_props_contain_function_like(
  props : Array[@engine.ObjectProp],
) -> Bool {
  for prop in props {
    match prop {
      KeyValue(key, expr) =>
        if obj_key_contains_function_like(key) ||
          expr_contains_function_like(expr) {
          return true
        }
      Method(_, _) => return true
      Getter(_, _) => return true
      Setter(_, _) => return true
      Shorthand(_) => ()
      Spread(expr) => if expr_contains_function_like(expr) { return true }
    }
  }
  false
}

///|
fn array_pattern_contains_function_like(
  pattern : Array[@engine.ArrayPatternElem],
) -> Bool {
  for elem in pattern {
    match elem {
      Bind(binding, default) => {
        if var_binding_contains_function_like(binding) {
          return true
        }
        match default {
          Some(expr) => if expr_contains_function_like(expr) { return true }
          None => ()
        }
      }
      Rest(binding) =>
        if var_binding_contains_function_like(binding) {
          return true
        }
      Hole => ()
    }
  }
  false
}

///|
fn object_pattern_contains_function_like(
  pattern : Array[@engine.ObjectPatternElem],
) -> Bool {
  for elem in pattern {
    match elem {
      Bind(key, binding, default) => {
        if obj_key_contains_function_like(key) {
          return true
        }
        if var_binding_contains_function_like(binding) {
          return true
        }
        match default {
          Some(expr) => if expr_contains_function_like(expr) { return true }
          None => ()
        }
      }
      Rest(binding) =>
        if var_binding_contains_function_like(binding) {
          return true
        }
    }
  }
  false
}

///|
fn var_binding_contains_function_like(binding : @engine.VarBinding) -> Bool {
  match binding {
    Name(_) => false
    ArrayPattern(pattern) => array_pattern_contains_function_like(pattern)
    ObjectPattern(pattern) => object_pattern_contains_function_like(pattern)
    Target(expr) => expr_contains_function_like(expr)
  }
}

///|
fn stmt_contains_function_like(stmt : @engine.Stmt) -> Bool {
  match stmt {
    ExprStmt(expr) => expr_contains_function_like(expr)
    VarDecl(_, decls) => {
      for decl in decls {
        let (binding, init) = decl
        if var_binding_contains_function_like(binding) {
          return true
        }
        match init {
          Some(expr) => if expr_contains_function_like(expr) { return true }
          None => ()
        }
      }
      false
    }
    Block(stmts) => stmts_contain_function_like(stmts)
    Label(_, body) => stmt_contains_function_like(body)
    FunctionDecl(_) => true
    ClassDecl(_) => true
    If(cond_expr, conseq, alt) =>
      if expr_contains_function_like(cond_expr) ||
        stmt_contains_function_like(conseq) {
        true
      } else {
        match alt {
          Some(inner) => stmt_contains_function_like(inner)
          None => false
        }
      }
    With(expr, body) =>
      expr_contains_function_like(expr) || stmt_contains_function_like(body)
    While(cond_expr, body) =>
      expr_contains_function_like(cond_expr) ||
      stmt_contains_function_like(body)
    For(init, test_expr, update_expr, body) => {
      let init_has = for_init_contains_function_like(init)
      let test_has = match test_expr {
        Some(expr) => expr_contains_function_like(expr)
        None => false
      }
      let update_has = match update_expr {
        Some(expr) => expr_contains_function_like(expr)
        None => false
      }
      init_has || test_has || update_has || stmt_contains_function_like(body)
    }
    ForIn(init, expr, body) =>
      for_init_contains_function_like(init) ||
      expr_contains_function_like(expr) ||
      stmt_contains_function_like(body)
    ForOf(init, expr, body) =>
      for_init_contains_function_like(init) ||
      expr_contains_function_like(expr) ||
      stmt_contains_function_like(body)
    ForAwaitOf(init, expr, body) =>
      for_init_contains_function_like(init) ||
      expr_contains_function_like(expr) ||
      stmt_contains_function_like(body)
    DoWhile(body, cond_expr) =>
      stmt_contains_function_like(body) ||
      expr_contains_function_like(cond_expr)
    Switch(discriminant, cases) => {
      if expr_contains_function_like(discriminant) {
        return true
      }
      for clause in cases {
        match clause {
          Case(expr, body) =>
            if expr_contains_function_like(expr) ||
              stmts_contain_function_like(body) {
              return true
            }
          Default(body) => if stmts_contain_function_like(body) { return true }
        }
      }
      false
    }
    Throw(expr) => expr_contains_function_like(expr)
    Try(try_body, catch_clause, finally_body) =>
      if stmt_contains_function_like(try_body) {
        true
      } else {
        let catch_has = match catch_clause {
          Some(clause) => stmt_contains_function_like(clause.body)
          None => false
        }
        if catch_has {
          true
        } else {
          match finally_body {
            Some(body) => stmt_contains_function_like(body)
            None => false
          }
        }
      }
    Return(expr) =>
      match expr {
        Some(inner) => expr_contains_function_like(inner)
        None => false
      }
    _ => false
  }
}

///|
fn stmts_contain_function_like(stmts : Array[@engine.Stmt]) -> Bool {
  for stmt in stmts {
    if stmt_contains_function_like(stmt) {
      return true
    }
  }
  false
}

///|
fn for_init_contains_function_like(init : @engine.ForInit) -> Bool {
  match init {
    None => false
    Var(_, decls) => {
      for decl in decls {
        let (binding, init) = decl
        if var_binding_contains_function_like(binding) {
          return true
        }
        match init {
          Some(expr) => if expr_contains_function_like(expr) { return true }
          None => ()
        }
      }
      false
    }
    Expr(expr) => expr_contains_function_like(expr)
  }
}

///|
fn for_loop_needs_per_iteration_env(
  init : @engine.ForInit,
  test_expr : @engine.Expr?,
  update_expr : @engine.Expr?,
  body : @engine.Stmt,
) -> Bool {
  if stmt_contains_function_like(body) {
    return true
  }
  if for_init_contains_function_like(init) {
    return true
  }
  match test_expr {
    Some(expr) => if expr_contains_function_like(expr) { return true }
    None => ()
  }
  match update_expr {
    Some(expr) => if expr_contains_function_like(expr) { return true }
    None => ()
  }
  false
}

///|
fn require_generator(this_value : Value?) -> ObjectValue raise {
  match this_value {
    Some(Object(obj)) =>
      match obj.generator_data {
        Some(_) =>
          if obj.async_generator_data is None {
            obj
          } else {
            let _ = throw_type_error("not a generator")
            obj
          }
        None => {
          let _ = throw_type_error("not a generator")
          obj
        }
      }
    _ => {
      let _ = throw_type_error("not a generator")
      new_object_struct(None)
    }
  }
}

///|
