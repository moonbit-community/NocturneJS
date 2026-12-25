///|
fn builtin_name_promise(func : BuiltinFunction) -> String {
  match func {
    PromiseConstructor => "Promise"
    PromiseResolve => "resolve"
    PromiseReject => "reject"
    PromiseThen => "then"
    PromiseCatch => "catch"
    PromiseFinally => "finally"
    PromiseAll => "all"
    PromiseAllSettled => "allSettled"
    PromiseAny => "any"
    PromiseRace => "race"
    PromiseTry => "try"
    PromiseWithResolvers => "withResolvers"
    PromiseReactionJob => ""
    PromiseResolveFunction => ""
    PromiseRejectFunction => ""
    PromiseResolveThenableJob => ""
    PromiseAllResolveElement => ""
    PromiseThenFinally => ""
    PromiseFinallyValueThunk => ""
    PromiseFinallyThrower => ""
    PromiseCapabilityExecutor => ""
    _ => ""
  }
}

///|
fn builtin_length_promise(func : BuiltinFunction) -> Int32 {
  match func {
    PromiseConstructor => 1
    PromiseResolve => 1
    PromiseReject => 1
    PromiseThen => 2
    PromiseCatch => 1
    PromiseFinally => 1
    PromiseAll => 1
    PromiseAllSettled => 1
    PromiseAny => 1
    PromiseRace => 1
    PromiseTry => 1
    PromiseWithResolvers => 0
    PromiseReactionJob => 0
    PromiseResolveFunction => 1
    PromiseRejectFunction => 1
    PromiseResolveThenableJob => 0
    PromiseAllResolveElement => 1
    PromiseThenFinally => 1
    PromiseFinallyValueThunk => 0
    PromiseFinallyThrower => 0
    PromiseCapabilityExecutor => 2
    _ => 0
  }
}
