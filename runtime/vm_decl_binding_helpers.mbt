///|
fn ensure_strict_binding_name(env : Env, name : String) -> Unit raise {
  if env.strict && (name == "eval" || name == "arguments") {
    let _ = throw_syntax_error("invalid identifier")
  }
}

///|
fn declare_binding_names(env : Env, binding : @engine.VarBinding) -> Unit raise {
  match binding {
    Name(name) => {
      ensure_strict_binding_name(env, name)
      env_declare(env, name, Undefined)
    }
    ArrayPattern(pattern) =>
      for elem in pattern {
        match elem {
          Bind(inner, _) => declare_binding_names(env, inner)
          Rest(inner) => declare_binding_names(env, inner)
          Hole => ()
        }
      }
    ObjectPattern(pattern) =>
      for elem in pattern {
        match elem {
          Bind(_, inner, _) => declare_binding_names(env, inner)
          Rest(inner) => declare_binding_names(env, inner)
        }
      }
    Target(_) => ()
  }
}

///|
fn declare_var_binding_names(
  env : Env,
  binding : @engine.VarBinding,
  configurable : Bool,
) -> Unit raise {
  match binding {
    Name(name) => {
      ensure_strict_binding_name(env, name)
      env_declare_var(env, name, configurable)
    }
    ArrayPattern(pattern) =>
      for elem in pattern {
        match elem {
          Bind(inner, _) => declare_var_binding_names(env, inner, configurable)
          Rest(inner) => declare_var_binding_names(env, inner, configurable)
          Hole => ()
        }
      }
    ObjectPattern(pattern) =>
      for elem in pattern {
        match elem {
          Bind(_, inner, _) =>
            declare_var_binding_names(env, inner, configurable)
          Rest(inner) => declare_var_binding_names(env, inner, configurable)
        }
      }
    Target(_) => ()
  }
}

///|
fn has_outer_non_global_var_binding(env : Env, name : String) -> Bool {
  let var_env = var_env_for(env)
  match var_env.parent {
    None => false
    Some(_) => var_env.bindings.get(name) is Some(_)
  }
}

///|
fn declare_var_binding_names_skip_outer_var(
  origin_env : Env,
  env : Env,
  binding : @engine.VarBinding,
  configurable : Bool,
) -> Unit raise {
  match binding {
    Name(name) => {
      ensure_strict_binding_name(env, name)
      if !has_outer_non_global_var_binding(origin_env, name) {
        env_declare_var(env, name, configurable)
      }
    }
    ArrayPattern(pattern) =>
      for elem in pattern {
        match elem {
          Bind(inner, _) =>
            declare_var_binding_names_skip_outer_var(
              origin_env, env, inner, configurable,
            )
          Rest(inner) =>
            declare_var_binding_names_skip_outer_var(
              origin_env, env, inner, configurable,
            )
          Hole => ()
        }
      }
    ObjectPattern(pattern) =>
      for elem in pattern {
        match elem {
          Bind(_, inner, _) =>
            declare_var_binding_names_skip_outer_var(
              origin_env, env, inner, configurable,
            )
          Rest(inner) =>
            declare_var_binding_names_skip_outer_var(
              origin_env, env, inner, configurable,
            )
        }
      }
    Target(_) => ()
  }
}

///|
fn declare_binding_uninitialized(
  env : Env,
  binding : @engine.VarBinding,
) -> Unit {
  match binding {
    Name(name) => env_declare_uninitialized(env, name)
    ArrayPattern(pattern) =>
      for elem in pattern {
        match elem {
          Bind(inner, _) => declare_binding_uninitialized(env, inner)
          Rest(inner) => declare_binding_uninitialized(env, inner)
          Hole => ()
        }
      }
    ObjectPattern(pattern) =>
      for elem in pattern {
        match elem {
          Bind(_, inner, _) => declare_binding_uninitialized(env, inner)
          Rest(inner) => declare_binding_uninitialized(env, inner)
        }
      }
    Target(_) => ()
  }
}
