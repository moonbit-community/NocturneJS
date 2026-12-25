///|
fn builtin_name_test262(func : BuiltinFunction) -> String {
  match func {
    Test262DetachArrayBuffer => "detachArrayBuffer"
    Test262EvalScript => "evalScript"
    Test262CodePointRange => "codePointRange"
    Test262CreateRealm => "createRealm"
    Test262Gc => "gc"
    Test262IsHTMLDDA => "IsHTMLDDA"
    Test262AgentStart => "start"
    Test262AgentGetReport => "getReport"
    Test262AgentBroadcast => "broadcast"
    Test262AgentReport => "report"
    Test262AgentLeaving => "leaving"
    Test262AgentReceiveBroadcast => "receiveBroadcast"
    Test262AgentSleep => "sleep"
    Test262AgentMonotonicNow => "monotonicNow"
    _ => ""
  }
}

///|
fn builtin_length_test262(func : BuiltinFunction) -> Int32 {
  match func {
    Test262DetachArrayBuffer => 1
    Test262EvalScript => 1
    Test262CodePointRange => 2
    Test262CreateRealm => 0
    Test262Gc => 0
    Test262IsHTMLDDA => 0
    Test262AgentStart => 1
    Test262AgentGetReport => 0
    Test262AgentBroadcast => 2
    Test262AgentReport => 1
    Test262AgentLeaving => 0
    Test262AgentReceiveBroadcast => 1
    Test262AgentSleep => 1
    Test262AgentMonotonicNow => 0
    _ => 0
  }
}
