///|
fn call_builtin_atomics(
  builtin : BuiltinValue,
  args : Array[Value],
) -> Value raise {
  match builtin.kind {
    AtomicsAdd => atomics_op_value(args, Add)
    AtomicsAnd => atomics_op_value(args, And)
    AtomicsOr => atomics_op_value(args, Or)
    AtomicsSub => atomics_op_value(args, Sub)
    AtomicsXor => atomics_op_value(args, Xor)
    AtomicsExchange => atomics_op_value(args, Exchange)
    AtomicsCompareExchange => atomics_op_value(args, CompareExchange)
    AtomicsLoad => atomics_op_value(args, Load)
    AtomicsStore => atomics_store_value(args)
    AtomicsIsLockFree => atomics_is_lock_free_value(args)
    AtomicsPause => atomics_pause_value(args)
    AtomicsWait => atomics_wait_value(args)
    AtomicsNotify => atomics_notify_value(args)
    _ => throw_type_error("invalid builtin")
  }
}
