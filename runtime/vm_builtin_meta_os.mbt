///|
fn builtin_name_os(func : BuiltinFunction) -> String {
  match func {
    OsSetTimeout => "setTimeout"
    OsClearTimeout => "clearTimeout"
    OsOpen => "open"
    OsClose => "close"
    OsRead => "read"
    OsWrite => "write"
    OsSeek => "seek"
    OsReaddir => "readdir"
    OsStat => "stat"
    OsLstat => "lstat"
    OsReadlink => "readlink"
    OsSymlink => "symlink"
    OsMkdir => "mkdir"
    OsRemove => "remove"
    OsUtimes => "utimes"
    OsGetcwd => "getcwd"
    OsRealpath => "realpath"
    OsIsatty => "isatty"
    OsExec => "exec"
    OsPipe => "pipe"
    OsWaitpid => "waitpid"
    OsKill => "kill"
    _ => ""
  }
}

///|
fn builtin_length_os(func : BuiltinFunction) -> Int32 {
  match func {
    OsSetTimeout => 2
    OsClearTimeout => 1
    OsOpen => 2
    OsClose => 1
    OsRead => 4
    OsWrite => 4
    OsSeek => 3
    OsReaddir => 1
    OsStat => 1
    OsLstat => 1
    OsReadlink => 1
    OsSymlink => 2
    OsMkdir => 2
    OsRemove => 1
    OsUtimes => 3
    OsGetcwd => 0
    OsRealpath => 1
    OsIsatty => 1
    OsExec => 2
    OsPipe => 0
    OsWaitpid => 2
    OsKill => 2
    _ => 0
  }
}
