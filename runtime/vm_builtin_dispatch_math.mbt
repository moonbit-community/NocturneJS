///|
fn call_builtin_math(
  builtin : BuiltinValue,
  args : Array[Value],
) -> Value raise {
  match builtin.kind {
    MathAbs =>
      if args.is_empty() {
        Number(nan())
      } else {
        Number(Double::abs(to_number(args[0])))
      }
    MathAcos =>
      if args.is_empty() {
        Number(nan())
      } else {
        Number(@math.acos(to_number(args[0])))
      }
    MathAcosh =>
      if args.is_empty() {
        Number(nan())
      } else {
        Number(@math.acosh(to_number(args[0])))
      }
    MathAsin =>
      if args.is_empty() {
        Number(nan())
      } else {
        Number(@math.asin(to_number(args[0])))
      }
    MathAsinh =>
      if args.is_empty() {
        Number(nan())
      } else {
        Number(@math.asinh(to_number(args[0])))
      }
    MathAtan =>
      if args.is_empty() {
        Number(nan())
      } else {
        Number(@math.atan(to_number(args[0])))
      }
    MathAtan2 => {
      let y = if args.is_empty() { nan() } else { to_number(args[0]) }
      let x = if args.length() < 2 { nan() } else { to_number(args[1]) }
      Number(@math.atan2(y, x))
    }
    MathAtanh =>
      if args.is_empty() {
        Number(nan())
      } else {
        Number(@math.atanh(to_number(args[0])))
      }
    MathCbrt =>
      if args.is_empty() {
        Number(nan())
      } else {
        Number(@math.cbrt(to_number(args[0])))
      }
    MathCeil =>
      if args.is_empty() {
        Number(nan())
      } else {
        Number(Double::ceil(to_number(args[0])))
      }
    MathClz32 => {
      let value = if args.is_empty() { nan() } else { to_number(args[0]) }
      Number(Double::from_int(math_clz32_value(value)))
    }
    MathCos =>
      if args.is_empty() {
        Number(nan())
      } else {
        Number(@math.cos(to_number(args[0])))
      }
    MathCosh =>
      if args.is_empty() {
        Number(nan())
      } else {
        Number(math_cosh_value(to_number(args[0])))
      }
    MathExp =>
      if args.is_empty() {
        Number(nan())
      } else {
        Number(@math.exp(to_number(args[0])))
      }
    MathExpm1 =>
      if args.is_empty() {
        Number(nan())
      } else {
        Number(@math.expm1(to_number(args[0])))
      }
    MathFloor =>
      if args.is_empty() {
        Number(nan())
      } else {
        Number(Double::floor(to_number(args[0])))
      }
    MathFround =>
      if args.is_empty() {
        Number(nan())
      } else {
        let value = Float::from_double(to_number(args[0])).to_double()
        Number(value)
      }
    MathF16Round =>
      if args.is_empty() {
        Number(nan())
      } else {
        Number(math_f16round_value(to_number(args[0])))
      }
    MathHypot => Number(math_hypot(args))
    MathImul => {
      let a = if args.is_empty() { 0.0 } else { to_number(args[0]) }
      let b = if args.length() < 2 { 0.0 } else { to_number(args[1]) }
      Number(Double::from_int(imul(a, b)))
    }
    MathLog =>
      if args.is_empty() {
        Number(nan())
      } else {
        Number(@math.ln(to_number(args[0])))
      }
    MathLog1p =>
      if args.is_empty() {
        Number(nan())
      } else {
        Number(@math.ln_1p(to_number(args[0])))
      }
    MathLog2 =>
      if args.is_empty() {
        Number(nan())
      } else {
        Number(@math.log2(to_number(args[0])))
      }
    MathLog10 =>
      if args.is_empty() {
        Number(nan())
      } else {
        Number(@math.log10(to_number(args[0])))
      }
    MathMax => Number(math_max(args))
    MathMin => Number(math_min(args))
    MathPow => {
      let base = if args.is_empty() { nan() } else { to_number(args[0]) }
      let exp = if args.length() < 2 { nan() } else { to_number(args[1]) }
      Number(@math.pow(base, exp))
    }
    MathRandom => Number(math_random_value())
    MathRound =>
      if args.is_empty() {
        Number(nan())
      } else {
        Number(math_round_value(to_number(args[0])))
      }
    MathSign =>
      if args.is_empty() {
        Number(nan())
      } else {
        Number(math_sign_value(to_number(args[0])))
      }
    MathSin =>
      if args.is_empty() {
        Number(nan())
      } else {
        Number(@math.sin(to_number(args[0])))
      }
    MathSinh =>
      if args.is_empty() {
        Number(nan())
      } else {
        Number(@math.sinh(to_number(args[0])))
      }
    MathSqrt =>
      if args.is_empty() {
        Number(nan())
      } else {
        Number(Double::sqrt(to_number(args[0])))
      }
    MathTan =>
      if args.is_empty() {
        Number(nan())
      } else {
        Number(@math.tan(to_number(args[0])))
      }
    MathTanh =>
      if args.is_empty() {
        Number(nan())
      } else {
        Number(@math.tanh(to_number(args[0])))
      }
    MathTrunc =>
      if args.is_empty() {
        Number(nan())
      } else {
        Number(math_trunc_value(to_number(args[0])))
      }
    MathSumPrecise => math_sum_precise(args)
    _ => throw_type_error("invalid builtin")
  }
}
