///|
fn builtin_name_module(func : BuiltinFunction) -> String {
  match func {
    ModuleImport => "__import"
    ModuleImportDynamic => "__import_dynamic"
    ModuleImportDynamicJob => ""
    ModuleImportBinding => "__import_binding"
    ModuleBinding => "__binding"
    ModuleExport => "__export"
    ModuleExportStar => "__export_star"
    ModuleAsyncFulfilled => ""
    ModuleAsyncRejected => ""
    _ => ""
  }
}

///|
fn builtin_length_module(func : BuiltinFunction) -> Int32 {
  match func {
    ModuleImport => 1
    ModuleImportDynamic => 1
    ModuleImportDynamicJob => 0
    ModuleImportBinding => 2
    ModuleBinding => 1
    ModuleExport => 2
    ModuleExportStar => 1
    ModuleAsyncFulfilled => 1
    ModuleAsyncRejected => 1
    _ => 0
  }
}
