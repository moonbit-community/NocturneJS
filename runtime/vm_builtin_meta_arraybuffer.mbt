///|
fn builtin_name_arraybuffer(func : BuiltinFunction) -> String {
  match func {
    ArrayBufferIsView => "isView"
    ArrayBufferByteLength => "get byteLength"
    ArrayBufferMaxByteLength => "get maxByteLength"
    ArrayBufferResizable => "get resizable"
    ArrayBufferDetached => "get detached"
    ArrayBufferConstructor => "ArrayBuffer"
    SharedArrayBufferConstructor => "SharedArrayBuffer"
    ArrayBufferSlice => "slice"
    ArrayBufferTransfer => "transfer"
    ArrayBufferTransferToFixedLength => "transferToFixedLength"
    ArrayBufferResize => "resize"
    SharedArrayBufferByteLength => "get byteLength"
    SharedArrayBufferMaxByteLength => "get maxByteLength"
    SharedArrayBufferGrowable => "get growable"
    SharedArrayBufferGrow => "grow"
    SharedArrayBufferSlice => "slice"
    DataViewConstructor => "DataView"
    DataViewGetBuffer => "get buffer"
    DataViewGetByteLength => "get byteLength"
    DataViewGetByteOffset => "get byteOffset"
    DataViewGetInt8 => "getInt8"
    DataViewGetUint8 => "getUint8"
    DataViewGetInt16 => "getInt16"
    DataViewGetUint16 => "getUint16"
    DataViewGetInt32 => "getInt32"
    DataViewGetUint32 => "getUint32"
    DataViewGetBigInt64 => "getBigInt64"
    DataViewGetBigUint64 => "getBigUint64"
    DataViewGetFloat16 => "getFloat16"
    DataViewGetFloat32 => "getFloat32"
    DataViewGetFloat64 => "getFloat64"
    DataViewSetInt8 => "setInt8"
    DataViewSetUint8 => "setUint8"
    DataViewSetInt16 => "setInt16"
    DataViewSetUint16 => "setUint16"
    DataViewSetInt32 => "setInt32"
    DataViewSetUint32 => "setUint32"
    DataViewSetBigInt64 => "setBigInt64"
    DataViewSetBigUint64 => "setBigUint64"
    DataViewSetFloat16 => "setFloat16"
    DataViewSetFloat32 => "setFloat32"
    DataViewSetFloat64 => "setFloat64"
    _ => ""
  }
}

///|
fn builtin_length_arraybuffer(func : BuiltinFunction) -> Int32 {
  match func {
    ArrayBufferIsView => 1
    ArrayBufferByteLength => 0
    ArrayBufferMaxByteLength => 0
    ArrayBufferResizable => 0
    ArrayBufferDetached => 0
    ArrayBufferConstructor => 1
    SharedArrayBufferConstructor => 1
    ArrayBufferSlice => 2
    ArrayBufferTransfer => 0
    ArrayBufferTransferToFixedLength => 0
    ArrayBufferResize => 1
    SharedArrayBufferByteLength => 0
    SharedArrayBufferMaxByteLength => 0
    SharedArrayBufferGrowable => 0
    SharedArrayBufferGrow => 1
    SharedArrayBufferSlice => 2
    DataViewConstructor => 1
    DataViewGetBuffer => 0
    DataViewGetByteLength => 0
    DataViewGetByteOffset => 0
    DataViewGetInt8 => 1
    DataViewGetUint8 => 1
    DataViewGetInt16 => 1
    DataViewGetUint16 => 1
    DataViewGetInt32 => 1
    DataViewGetUint32 => 1
    DataViewGetBigInt64 => 1
    DataViewGetBigUint64 => 1
    DataViewGetFloat16 => 1
    DataViewGetFloat32 => 1
    DataViewGetFloat64 => 1
    DataViewSetInt8 => 2
    DataViewSetUint8 => 2
    DataViewSetInt16 => 2
    DataViewSetUint16 => 2
    DataViewSetInt32 => 2
    DataViewSetUint32 => 2
    DataViewSetBigInt64 => 2
    DataViewSetBigUint64 => 2
    DataViewSetFloat16 => 2
    DataViewSetFloat32 => 2
    DataViewSetFloat64 => 2
    _ => 0
  }
}
