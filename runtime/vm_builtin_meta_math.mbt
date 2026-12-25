///|
fn builtin_name_math(func : BuiltinFunction) -> String {
  match func {
    MathAbs => "abs"
    MathAcos => "acos"
    MathAcosh => "acosh"
    MathAsin => "asin"
    MathAsinh => "asinh"
    MathAtan => "atan"
    MathAtan2 => "atan2"
    MathAtanh => "atanh"
    MathCbrt => "cbrt"
    MathCeil => "ceil"
    MathClz32 => "clz32"
    MathCos => "cos"
    MathCosh => "cosh"
    MathExp => "exp"
    MathExpm1 => "expm1"
    MathFloor => "floor"
    MathFround => "fround"
    MathF16Round => "f16round"
    MathHypot => "hypot"
    MathImul => "imul"
    MathLog => "log"
    MathLog1p => "log1p"
    MathLog2 => "log2"
    MathLog10 => "log10"
    MathMax => "max"
    MathMin => "min"
    MathPow => "pow"
    MathRandom => "random"
    MathRound => "round"
    MathSign => "sign"
    MathSin => "sin"
    MathSinh => "sinh"
    MathSqrt => "sqrt"
    MathTan => "tan"
    MathTanh => "tanh"
    MathTrunc => "trunc"
    MathSumPrecise => "sumPrecise"
    _ => ""
  }
}

///|
fn builtin_length_math(func : BuiltinFunction) -> Int32 {
  match func {
    MathAbs => 1
    MathAcos => 1
    MathAcosh => 1
    MathAsin => 1
    MathAsinh => 1
    MathAtan => 1
    MathAtan2 => 2
    MathAtanh => 1
    MathCbrt => 1
    MathCeil => 1
    MathClz32 => 1
    MathCos => 1
    MathCosh => 1
    MathExp => 1
    MathExpm1 => 1
    MathFloor => 1
    MathFround => 1
    MathF16Round => 1
    MathHypot => 2
    MathImul => 2
    MathLog => 1
    MathLog1p => 1
    MathLog2 => 1
    MathLog10 => 1
    MathMax => 2
    MathMin => 2
    MathPow => 2
    MathRandom => 0
    MathRound => 1
    MathSign => 1
    MathSin => 1
    MathSinh => 1
    MathSqrt => 1
    MathTan => 1
    MathTanh => 1
    MathTrunc => 1
    MathSumPrecise => 1
    _ => 0
  }
}
