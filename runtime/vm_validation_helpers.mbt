///|
fn validate_context_in_expr_opt(
  expr_opt : @engine.Expr?,
  allow_new_target : Bool,
  allow_super : Bool,
  allow_super_call : Bool,
) -> Unit raise {
  match expr_opt {
    Some(expr) =>
      validate_context_in_expr(
        expr, allow_new_target, allow_super, allow_super_call,
      )
    None => ()
  }
}

///|
fn validate_context_in_expr_list(
  exprs : Array[@engine.Expr],
  allow_new_target : Bool,
  allow_super : Bool,
  allow_super_call : Bool,
) -> Unit raise {
  for expr in exprs {
    validate_context_in_expr(
      expr, allow_new_target, allow_super, allow_super_call,
    )
  }
}

///|
fn validate_context_in_member_key(
  key : @engine.MemberKey,
  allow_new_target : Bool,
  allow_super : Bool,
  allow_super_call : Bool,
) -> Unit raise {
  match key {
    Computed(expr) =>
      validate_context_in_expr(
        expr, allow_new_target, allow_super, allow_super_call,
      )
    _ => ()
  }
}

///|
fn validate_context_in_obj_key(
  key : @engine.ObjKey,
  allow_new_target : Bool,
  allow_super : Bool,
  allow_super_call : Bool,
) -> Unit raise {
  match key {
    Computed(expr) =>
      validate_context_in_expr(
        expr, allow_new_target, allow_super, allow_super_call,
      )
    _ => ()
  }
}

///|
fn validate_context_in_var_binding(
  binding : @engine.VarBinding,
  allow_new_target : Bool,
  allow_super : Bool,
  allow_super_call : Bool,
) -> Unit raise {
  match binding {
    Name(_) => ()
    ArrayPattern(pattern) =>
      validate_context_in_array_pattern(
        pattern, allow_new_target, allow_super, allow_super_call,
      )
    ObjectPattern(pattern) =>
      validate_context_in_object_pattern(
        pattern, allow_new_target, allow_super, allow_super_call,
      )
    Target(expr) =>
      validate_context_in_expr(
        expr, allow_new_target, allow_super, allow_super_call,
      )
  }
}

///|
fn validate_context_in_array_pattern(
  pattern : Array[@engine.ArrayPatternElem],
  allow_new_target : Bool,
  allow_super : Bool,
  allow_super_call : Bool,
) -> Unit raise {
  for elem in pattern {
    match elem {
      Bind(inner, init) => {
        validate_context_in_var_binding(
          inner, allow_new_target, allow_super, allow_super_call,
        )
        validate_context_in_expr_opt(
          init, allow_new_target, allow_super, allow_super_call,
        )
      }
      Rest(inner) =>
        validate_context_in_var_binding(
          inner, allow_new_target, allow_super, allow_super_call,
        )
      Hole => ()
    }
  }
}

///|
fn validate_context_in_object_pattern(
  pattern : Array[@engine.ObjectPatternElem],
  allow_new_target : Bool,
  allow_super : Bool,
  allow_super_call : Bool,
) -> Unit raise {
  for elem in pattern {
    match elem {
      Bind(key, inner, init) => {
        validate_context_in_obj_key(
          key, allow_new_target, allow_super, allow_super_call,
        )
        validate_context_in_var_binding(
          inner, allow_new_target, allow_super, allow_super_call,
        )
        validate_context_in_expr_opt(
          init, allow_new_target, allow_super, allow_super_call,
        )
      }
      Rest(inner) =>
        validate_context_in_var_binding(
          inner, allow_new_target, allow_super, allow_super_call,
        )
    }
  }
}

///|
fn validate_context_in_function(
  func : @engine.FunctionDef,
  parent_allow_new_target : Bool,
  parent_allow_super : Bool,
  parent_allow_super_call : Bool,
  allow_super : Bool,
  allow_super_call : Bool,
) -> Unit raise {
  let (next_allow_new_target, next_allow_super, next_allow_super_call) = if func.is_arrow {
    (parent_allow_new_target, parent_allow_super, parent_allow_super_call)
  } else {
    (true, allow_super, allow_super_call)
  }
  for init in func.param_inits {
    validate_context_in_expr_opt(
      init, next_allow_new_target, next_allow_super, next_allow_super_call,
    )
  }
  for param in func.params {
    validate_context_in_var_binding(
      param.binding,
      next_allow_new_target,
      next_allow_super,
      next_allow_super_call,
    )
  }
  for stmt in func.body {
    validate_context_in_stmt(
      stmt, next_allow_new_target, next_allow_super, next_allow_super_call,
    )
  }
}

///|
fn obj_key_is_constructor(key : @engine.ObjKey) -> Bool {
  match key {
    Ident(name) => name == "constructor"
    String(name) => name == "constructor"
    _ => false
  }
}

///|
fn validate_context_in_class(
  class_def : @engine.ClassDef,
  allow_new_target : Bool,
  allow_super : Bool,
  allow_super_call : Bool,
) -> Unit raise {
  match class_def.super_class {
    Some(expr) =>
      validate_context_in_expr(
        expr, allow_new_target, allow_super, allow_super_call,
      )
    None => ()
  }
  let is_derived = class_def.super_class is Some(_)
  for member_ in class_def.body {
    match member_ {
      Method(key, func, is_static) => {
        validate_context_in_obj_key(
          key, allow_new_target, allow_super, allow_super_call,
        )
        let is_ctor = !is_static && obj_key_is_constructor(key)
        let ctor_allow_super_call = is_ctor && is_derived
        validate_context_in_function(
          func, allow_new_target, allow_super, allow_super_call, true, ctor_allow_super_call,
        )
      }
      Getter(key, func, _) => {
        validate_context_in_obj_key(
          key, allow_new_target, allow_super, allow_super_call,
        )
        validate_context_in_function(
          func, allow_new_target, allow_super, allow_super_call, true, false,
        )
      }
      Setter(key, func, _) => {
        validate_context_in_obj_key(
          key, allow_new_target, allow_super, allow_super_call,
        )
        validate_context_in_function(
          func, allow_new_target, allow_super, allow_super_call, true, false,
        )
      }
      Field(key, init, _) => {
        validate_context_in_obj_key(
          key, allow_new_target, allow_super, allow_super_call,
        )
        match init {
          Some(expr) => validate_context_in_expr(expr, true, true, false)
          None => ()
        }
      }
      StaticBlock(stmts) =>
        for stmt in stmts {
          validate_context_in_stmt(stmt, true, true, false)
        }
    }
  }
}

///|
fn validate_context_in_expr(
  expr : @engine.Expr,
  allow_new_target : Bool,
  allow_super : Bool,
  allow_super_call : Bool,
) -> Unit raise {
  match expr {
    TemplateLiteral(_, exprs) =>
      validate_context_in_expr_list(
        exprs, allow_new_target, allow_super, allow_super_call,
      )
    TaggedTemplate(callee, _, exprs) => {
      validate_context_in_expr(
        callee, allow_new_target, allow_super, allow_super_call,
      )
      validate_context_in_expr_list(
        exprs, allow_new_target, allow_super, allow_super_call,
      )
    }
    Await(inner, _) =>
      validate_context_in_expr(
        inner, allow_new_target, allow_super, allow_super_call,
      )
    Unary(_, inner, _) =>
      validate_context_in_expr(
        inner, allow_new_target, allow_super, allow_super_call,
      )
    Update(_, inner, _, _) =>
      validate_context_in_expr(
        inner, allow_new_target, allow_super, allow_super_call,
      )
    Yield(expr_opt, _) =>
      validate_context_in_expr_opt(
        expr_opt, allow_new_target, allow_super, allow_super_call,
      )
    NewTarget(_) =>
      if !allow_new_target {
        let _ = throw_syntax_error("new.target only allowed within functions")
      }
    Super => {
      let _ = throw_syntax_error("invalid use of 'super'")
    }
    New(callee, args) => {
      validate_context_in_expr(
        callee, allow_new_target, allow_super, allow_super_call,
      )
      validate_context_in_expr_list(
        args, allow_new_target, allow_super, allow_super_call,
      )
    }
    Binary(_, left, right, _) => {
      validate_context_in_expr(
        left, allow_new_target, allow_super, allow_super_call,
      )
      validate_context_in_expr(
        right, allow_new_target, allow_super, allow_super_call,
      )
    }
    PrivateIn(_, rhs, _) =>
      validate_context_in_expr(
        rhs, allow_new_target, allow_super, allow_super_call,
      )
    Conditional(cond_expr, conseq, alt) => {
      validate_context_in_expr(
        cond_expr, allow_new_target, allow_super, allow_super_call,
      )
      validate_context_in_expr(
        conseq, allow_new_target, allow_super, allow_super_call,
      )
      validate_context_in_expr(
        alt, allow_new_target, allow_super, allow_super_call,
      )
    }
    Sequence(exprs) =>
      validate_context_in_expr_list(
        exprs, allow_new_target, allow_super, allow_super_call,
      )
    Paren(inner) =>
      validate_context_in_expr(
        inner, allow_new_target, allow_super, allow_super_call,
      )
    Assign(_, rhs, _, _) =>
      validate_context_in_expr(
        rhs, allow_new_target, allow_super, allow_super_call,
      )
    AssignInvalid(lhs, rhs, _) => {
      validate_context_in_expr(
        lhs, allow_new_target, allow_super, allow_super_call,
      )
      validate_context_in_expr(
        rhs, allow_new_target, allow_super, allow_super_call,
      )
    }
    AssignArray(pattern, rhs) => {
      validate_context_in_array_pattern(
        pattern, allow_new_target, allow_super, allow_super_call,
      )
      validate_context_in_expr(
        rhs, allow_new_target, allow_super, allow_super_call,
      )
    }
    AssignObject(pattern, rhs) => {
      validate_context_in_object_pattern(
        pattern, allow_new_target, allow_super, allow_super_call,
      )
      validate_context_in_expr(
        rhs, allow_new_target, allow_super, allow_super_call,
      )
    }
    AssignOp(_, lhs, rhs, _) => {
      validate_context_in_expr(
        lhs, allow_new_target, allow_super, allow_super_call,
      )
      validate_context_in_expr(
        rhs, allow_new_target, allow_super, allow_super_call,
      )
    }
    AssignMember(obj, key, rhs, _) =>
      match obj {
        Super => {
          if !allow_super {
            let _ = throw_syntax_error("'super' is only valid in a method")
          }
          validate_context_in_member_key(
            key, allow_new_target, allow_super, allow_super_call,
          )
          validate_context_in_expr(
            rhs, allow_new_target, allow_super, allow_super_call,
          )
        }
        _ => {
          validate_context_in_expr(
            obj, allow_new_target, allow_super, allow_super_call,
          )
          validate_context_in_member_key(
            key, allow_new_target, allow_super, allow_super_call,
          )
          validate_context_in_expr(
            rhs, allow_new_target, allow_super, allow_super_call,
          )
        }
      }
    Call(callee, args, _) => {
      match callee {
        Super =>
          if !allow_super_call {
            let _ = throw_syntax_error(
              "super() is only valid in a derived class constructor",
            )
          }
        Member(Super, key, _) => {
          if !allow_super {
            let _ = throw_syntax_error("'super' is only valid in a method")
          }
          validate_context_in_member_key(
            key, allow_new_target, allow_super, allow_super_call,
          )
        }
        _ =>
          validate_context_in_expr(
            callee, allow_new_target, allow_super, allow_super_call,
          )
      }
      validate_context_in_expr_list(
        args, allow_new_target, allow_super, allow_super_call,
      )
    }
    Member(obj, key, _) =>
      match obj {
        Super => {
          if !allow_super {
            let _ = throw_syntax_error("'super' is only valid in a method")
          }
          validate_context_in_member_key(
            key, allow_new_target, allow_super, allow_super_call,
          )
        }
        _ => {
          validate_context_in_expr(
            obj, allow_new_target, allow_super, allow_super_call,
          )
          validate_context_in_member_key(
            key, allow_new_target, allow_super, allow_super_call,
          )
        }
      }
    OptionalChain(base, segments) => {
      validate_context_in_expr(
        base, allow_new_target, allow_super, allow_super_call,
      )
      for segment in segments {
        match segment {
          Member(key, _, _) =>
            validate_context_in_member_key(
              key, allow_new_target, allow_super, allow_super_call,
            )
          Call(args, _, _) =>
            validate_context_in_expr_list(
              args, allow_new_target, allow_super, allow_super_call,
            )
        }
      }
    }
    FunctionExpr(func) => {
      let inner_labels : Array[(String, Bool)] = []
      for inner in func.body {
        validate_break_continue_in_stmt(inner, 0, 0, inner_labels)
      }
      validate_context_in_function(
        func, allow_new_target, allow_super, allow_super_call, false, false,
      )
    }
    ClassExpr(class_def) => {
      for member_ in class_def.body {
        match member_ {
          Method(_, func, _) | Getter(_, func, _) | Setter(_, func, _) => {
            let inner_labels : Array[(String, Bool)] = []
            for inner in func.body {
              validate_break_continue_in_stmt(inner, 0, 0, inner_labels)
            }
          }
          StaticBlock(stmts) => {
            let inner_labels : Array[(String, Bool)] = []
            for inner in stmts {
              validate_break_continue_in_stmt(inner, 0, 0, inner_labels)
            }
          }
          _ => ()
        }
      }
      validate_context_in_class(
        class_def, allow_new_target, allow_super, allow_super_call,
      )
    }
    ObjectLiteral(props) =>
      for prop in props {
        match prop {
          KeyValue(key, value) => {
            validate_context_in_obj_key(
              key, allow_new_target, allow_super, allow_super_call,
            )
            validate_context_in_expr(
              value, allow_new_target, allow_super, allow_super_call,
            )
          }
          Method(key, func) => {
            validate_context_in_obj_key(
              key, allow_new_target, allow_super, allow_super_call,
            )
            validate_context_in_function(
              func, allow_new_target, allow_super, allow_super_call, true, false,
            )
          }
          Getter(key, func) => {
            validate_context_in_obj_key(
              key, allow_new_target, allow_super, allow_super_call,
            )
            validate_context_in_function(
              func, allow_new_target, allow_super, allow_super_call, true, false,
            )
          }
          Setter(key, func) => {
            validate_context_in_obj_key(
              key, allow_new_target, allow_super, allow_super_call,
            )
            validate_context_in_function(
              func, allow_new_target, allow_super, allow_super_call, true, false,
            )
          }
          Shorthand(_) => ()
          Spread(inner) =>
            validate_context_in_expr(
              inner, allow_new_target, allow_super, allow_super_call,
            )
        }
      }
    ArrayLiteral(elems) =>
      for elem in elems {
        match elem {
          Some(inner) =>
            validate_context_in_expr(
              inner, allow_new_target, allow_super, allow_super_call,
            )
          None => ()
        }
      }
    Spread(inner) =>
      validate_context_in_expr(
        inner, allow_new_target, allow_super, allow_super_call,
      )
    _ => ()
  }
}

///|
fn validate_context_in_stmt(
  stmt : @engine.Stmt,
  allow_new_target : Bool,
  allow_super : Bool,
  allow_super_call : Bool,
) -> Unit raise {
  match stmt {
    Empty => ()
    ExprStmt(expr) =>
      validate_context_in_expr(
        expr, allow_new_target, allow_super, allow_super_call,
      )
    VarDecl(_, decls) =>
      for decl in decls {
        let (binding, init) = decl
        validate_context_in_var_binding(
          binding, allow_new_target, allow_super, allow_super_call,
        )
        validate_context_in_expr_opt(
          init, allow_new_target, allow_super, allow_super_call,
        )
      }
    Block(stmts) =>
      for inner in stmts {
        validate_context_in_stmt(
          inner, allow_new_target, allow_super, allow_super_call,
        )
      }
    Label(_, body) =>
      validate_context_in_stmt(
        body, allow_new_target, allow_super, allow_super_call,
      )
    FunctionDecl(func) =>
      validate_context_in_function(
        func, allow_new_target, allow_super, allow_super_call, false, false,
      )
    ClassDecl(class_def) =>
      validate_context_in_class(
        class_def, allow_new_target, allow_super, allow_super_call,
      )
    Return(expr_opt) =>
      validate_context_in_expr_opt(
        expr_opt, allow_new_target, allow_super, allow_super_call,
      )
    If(cond_expr, conseq, alt) => {
      validate_context_in_expr(
        cond_expr, allow_new_target, allow_super, allow_super_call,
      )
      validate_context_in_stmt(
        conseq, allow_new_target, allow_super, allow_super_call,
      )
      match alt {
        Some(inner) =>
          validate_context_in_stmt(
            inner, allow_new_target, allow_super, allow_super_call,
          )
        None => ()
      }
    }
    With(expr, body) => {
      validate_context_in_expr(
        expr, allow_new_target, allow_super, allow_super_call,
      )
      validate_context_in_stmt(
        body, allow_new_target, allow_super, allow_super_call,
      )
    }
    While(cond_expr, body) => {
      validate_context_in_expr(
        cond_expr, allow_new_target, allow_super, allow_super_call,
      )
      validate_context_in_stmt(
        body, allow_new_target, allow_super, allow_super_call,
      )
    }
    For(init, test_expr, update_expr, body) => {
      match init {
        Var(_, decls) =>
          for decl in decls {
            let (binding, init_expr) = decl
            validate_context_in_var_binding(
              binding, allow_new_target, allow_super, allow_super_call,
            )
            validate_context_in_expr_opt(
              init_expr, allow_new_target, allow_super, allow_super_call,
            )
          }
        Expr(expr) =>
          validate_context_in_expr(
            expr, allow_new_target, allow_super, allow_super_call,
          )
        None => ()
      }
      validate_context_in_expr_opt(
        test_expr, allow_new_target, allow_super, allow_super_call,
      )
      validate_context_in_expr_opt(
        update_expr, allow_new_target, allow_super, allow_super_call,
      )
      validate_for_head_lexical_conflicts(init, body)
      validate_context_in_stmt(
        body, allow_new_target, allow_super, allow_super_call,
      )
    }
    ForIn(init, expr, body) => {
      match init {
        Var(_, decls) =>
          for decl in decls {
            let (binding, init_expr) = decl
            validate_context_in_var_binding(
              binding, allow_new_target, allow_super, allow_super_call,
            )
            validate_context_in_expr_opt(
              init_expr, allow_new_target, allow_super, allow_super_call,
            )
          }
        Expr(expr) =>
          validate_context_in_expr(
            expr, allow_new_target, allow_super, allow_super_call,
          )
        None => ()
      }
      validate_context_in_expr(
        expr, allow_new_target, allow_super, allow_super_call,
      )
      validate_for_head_lexical_conflicts(init, body)
      validate_context_in_stmt(
        body, allow_new_target, allow_super, allow_super_call,
      )
    }
    ForOf(init, expr, body) => {
      match init {
        Var(_, decls) =>
          for decl in decls {
            let (binding, init_expr) = decl
            validate_context_in_var_binding(
              binding, allow_new_target, allow_super, allow_super_call,
            )
            validate_context_in_expr_opt(
              init_expr, allow_new_target, allow_super, allow_super_call,
            )
          }
        Expr(expr) =>
          validate_context_in_expr(
            expr, allow_new_target, allow_super, allow_super_call,
          )
        None => ()
      }
      validate_context_in_expr(
        expr, allow_new_target, allow_super, allow_super_call,
      )
      validate_for_head_lexical_conflicts(init, body)
      validate_context_in_stmt(
        body, allow_new_target, allow_super, allow_super_call,
      )
    }
    ForAwaitOf(init, expr, body) => {
      match init {
        Var(_, decls) =>
          for decl in decls {
            let (binding, init_expr) = decl
            validate_context_in_var_binding(
              binding, allow_new_target, allow_super, allow_super_call,
            )
            validate_context_in_expr_opt(
              init_expr, allow_new_target, allow_super, allow_super_call,
            )
          }
        Expr(expr) =>
          validate_context_in_expr(
            expr, allow_new_target, allow_super, allow_super_call,
          )
        None => ()
      }
      validate_context_in_expr(
        expr, allow_new_target, allow_super, allow_super_call,
      )
      validate_for_head_lexical_conflicts(init, body)
      validate_context_in_stmt(
        body, allow_new_target, allow_super, allow_super_call,
      )
    }
    DoWhile(body, cond_expr) => {
      validate_context_in_stmt(
        body, allow_new_target, allow_super, allow_super_call,
      )
      validate_context_in_expr(
        cond_expr, allow_new_target, allow_super, allow_super_call,
      )
    }
    Switch(discriminant, cases) => {
      validate_context_in_expr(
        discriminant, allow_new_target, allow_super, allow_super_call,
      )
      for clause in cases {
        let body = match clause {
          Case(expr, stmts) => {
            validate_context_in_expr(
              expr, allow_new_target, allow_super, allow_super_call,
            )
            stmts
          }
          Default(stmts) => stmts
        }
        for inner in body {
          validate_context_in_stmt(
            inner, allow_new_target, allow_super, allow_super_call,
          )
        }
      }
    }
    Throw(expr) =>
      validate_context_in_expr(
        expr, allow_new_target, allow_super, allow_super_call,
      )
    Try(try_body, catch_clause, finally_body) => {
      validate_context_in_stmt(
        try_body, allow_new_target, allow_super, allow_super_call,
      )
      match catch_clause {
        Some(clause) =>
          validate_context_in_stmt(
            clause.body,
            allow_new_target,
            allow_super,
            allow_super_call,
          )
        None => ()
      }
      match finally_body {
        Some(inner) =>
          validate_context_in_stmt(
            inner, allow_new_target, allow_super, allow_super_call,
          )
        None => ()
      }
    }
    _ => ()
  }
}

///|
fn validate_for_head_lexical_conflicts(
  init : @engine.ForInit,
  body : @engine.Stmt,
) -> Unit raise {
  match init {
    Var(kind, decls) =>
      if !(kind is Var) {
        let bound_names : Array[String] = []
        for decl in decls {
          let (binding, _) = decl
          eval_collect_var_names_in_binding(binding, bound_names)
        }
        if !bound_names.is_empty() {
          let var_names : Array[String] = []
          eval_collect_var_names_in_stmt(body, var_names)
          let seen : Map[String, Bool] = Map([])
          for name in var_names {
            seen.set(name, true)
          }
          for name in bound_names {
            if seen.contains(name) {
              let _ = throw_syntax_error("invalid identifier")
            }
          }
        }
      }
    _ => ()
  }
}
