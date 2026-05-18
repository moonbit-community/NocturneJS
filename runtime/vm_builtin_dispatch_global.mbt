///|
fn call_builtin_global(
  builtin : BuiltinValue,
  args : Array[Value],
) -> Value raise {
  match builtin.kind {
    Eval => {
      let eval_env = match builtin.realm_env {
        Some(env) => env
        None =>
          match root_env() {
            Some(env) => env
            None => Env::new(None)
          }
      }
      eval_with_env_mode(eval_env, args, false)
    }
    IsNaN => {
      let value = if args.is_empty() { Undefined } else { args[0] }
      Bool(Double::is_nan(to_number(value)))
    }
    IsFinite => {
      let value = if args.is_empty() { Undefined } else { args[0] }
      let num = to_number(value)
      Bool(!Double::is_nan(num) && !Double::is_inf(num))
    }
    ParseInt => parse_int_value(args)
    ParseFloat => parse_float_value(args)
    DecodeURI => {
      let text = if args.is_empty() {
        "undefined"
      } else {
        to_string_strict(args[0])
      }
      String(uri_decode(text, false))
    }
    DecodeURIComponent => {
      let text = if args.is_empty() {
        "undefined"
      } else {
        to_string_strict(args[0])
      }
      String(uri_decode(text, true))
    }
    EncodeURI => {
      let text = if args.is_empty() {
        "undefined"
      } else {
        to_string_strict(args[0])
      }
      String(uri_encode(text, false))
    }
    EncodeURIComponent => {
      let text = if args.is_empty() {
        "undefined"
      } else {
        to_string_strict(args[0])
      }
      String(uri_encode(text, true))
    }
    _ => throw_type_error("invalid builtin")
  }
}
