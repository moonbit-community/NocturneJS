///|
#derive(Debug)
pub struct Host {}

///|
#warnings("-unnecessary_annotation")
pub fn Host::new() -> Host {
  Host::{  }
}

///|
pub fn Host::install(self : Host, vm : @runtime.Vm) -> @runtime.Vm {
  let _ = self
  vm
}
