///|
fn builtin_name_atomics(func : BuiltinFunction) -> String {
  match func {
    AtomicsAdd => "add"
    AtomicsAnd => "and"
    AtomicsOr => "or"
    AtomicsSub => "sub"
    AtomicsXor => "xor"
    AtomicsExchange => "exchange"
    AtomicsCompareExchange => "compareExchange"
    AtomicsLoad => "load"
    AtomicsStore => "store"
    AtomicsIsLockFree => "isLockFree"
    AtomicsPause => "pause"
    AtomicsWait => "wait"
    AtomicsNotify => "notify"
    _ => ""
  }
}

///|
fn builtin_length_atomics(func : BuiltinFunction) -> Int32 {
  match func {
    AtomicsAdd => 3
    AtomicsAnd => 3
    AtomicsOr => 3
    AtomicsSub => 3
    AtomicsXor => 3
    AtomicsExchange => 3
    AtomicsCompareExchange => 4
    AtomicsLoad => 2
    AtomicsStore => 3
    AtomicsIsLockFree => 1
    AtomicsPause => 0
    AtomicsWait => 4
    AtomicsNotify => 3
    _ => 0
  }
}
