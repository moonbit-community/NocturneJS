///|
fn expr_is_export_call(expr : @engine.Expr) -> Bool {
  match expr {
    Call(callee, _, _) =>
      match callee {
        Ident(name, _) => name == "__export"
        _ => false
      }
    Sequence(exprs) => {
      for inner in exprs {
        if expr_is_export_call(inner) {
          return true
        }
      }
      false
    }
    Paren(inner) => expr_is_export_call(inner)
    _ => false
  }
}

///|
fn block_is_export_wrapper(body : Array[@engine.Stmt]) -> Bool {
  if body.length() == 1 {
    return match body[0] {
      ExprStmt(expr) => expr_is_export_call(expr)
      _ => false
    }
  }
  if body.length() != 2 {
    return false
  }
  let first_ok = match body[0] {
    FunctionDecl(_) | ClassDecl(_) | VarDecl(_, _) => true
    _ => false
  }
  if !first_ok {
    return false
  }
  match body[1] {
    ExprStmt(expr) => expr_is_export_call(expr)
    _ => false
  }
}

///|
fn block_needs_lex_env(body : Array[@engine.Stmt], is_strict : Bool) -> Bool {
  for stmt in body {
    if stmt_needs_lex_env(stmt, is_strict) {
      return true
    }
  }
  false
}

///|
fn stmt_needs_lex_env(stmt : @engine.Stmt, is_strict : Bool) -> Bool {
  match stmt {
    VarDecl(kind, _) => !(kind is Var)
    ClassDecl(_) => true
    FunctionDecl(_) => true
    Label(_, inner) => stmt_needs_lex_env(inner, is_strict)
    _ => false
  }
}
