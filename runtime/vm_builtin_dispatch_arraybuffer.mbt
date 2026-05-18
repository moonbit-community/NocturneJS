///|
fn call_builtin_arraybuffer(
  builtin : BuiltinValue,
  args : Array[Value],
) -> Value raise {
  match builtin.kind {
    DataViewConstructor =>
      throw_type_error("DataView constructor requires 'new'")
    ArrayBufferIsView => {
      let value = if args.is_empty() { Undefined } else { args[0] }
      match value {
        Array(arr) => Bool(arr.typed_array_data is Some(_))
        Object(obj) => Bool(obj.dataview_data is Some(_))
        _ => Bool(false)
      }
    }
    DataViewGetBuffer => {
      let (_, data) = require_dataview_data(builtin.this_value)
      Object(data.buffer)
    }
    DataViewGetByteLength => {
      let (_, data) = require_dataview_data(builtin.this_value)
      if dataview_is_oob(data) {
        return throw_type_error("ArrayBuffer is detached or resized")
      }
      Number(Double::from_int(dataview_effective_length(data)))
    }
    DataViewGetByteOffset => {
      let (_, data) = require_dataview_data(builtin.this_value)
      if dataview_is_oob(data) {
        return throw_type_error("ArrayBuffer is detached or resized")
      }
      Number(Double::from_int(data.byte_offset))
    }
    DataViewGetInt8 => {
      let (_, data) = require_dataview_data(builtin.this_value)
      dataview_get_value(data, args, Int8)
    }
    DataViewGetUint8 => {
      let (_, data) = require_dataview_data(builtin.this_value)
      dataview_get_value(data, args, Uint8)
    }
    DataViewGetInt16 => {
      let (_, data) = require_dataview_data(builtin.this_value)
      dataview_get_value(data, args, Int16)
    }
    DataViewGetUint16 => {
      let (_, data) = require_dataview_data(builtin.this_value)
      dataview_get_value(data, args, Uint16)
    }
    DataViewGetInt32 => {
      let (_, data) = require_dataview_data(builtin.this_value)
      dataview_get_value(data, args, Int32)
    }
    DataViewGetUint32 => {
      let (_, data) = require_dataview_data(builtin.this_value)
      dataview_get_value(data, args, Uint32)
    }
    DataViewGetBigInt64 => {
      let (_, data) = require_dataview_data(builtin.this_value)
      dataview_get_value(data, args, BigInt64)
    }
    DataViewGetBigUint64 => {
      let (_, data) = require_dataview_data(builtin.this_value)
      dataview_get_value(data, args, BigUint64)
    }
    DataViewGetFloat16 => {
      let (_, data) = require_dataview_data(builtin.this_value)
      dataview_get_value(data, args, Float16)
    }
    DataViewGetFloat32 => {
      let (_, data) = require_dataview_data(builtin.this_value)
      dataview_get_value(data, args, Float32)
    }
    DataViewGetFloat64 => {
      let (_, data) = require_dataview_data(builtin.this_value)
      dataview_get_value(data, args, Float64)
    }
    DataViewSetInt8 => {
      let (_, data) = require_dataview_data(builtin.this_value)
      dataview_set_value(data, args, Int8)
    }
    DataViewSetUint8 => {
      let (_, data) = require_dataview_data(builtin.this_value)
      dataview_set_value(data, args, Uint8)
    }
    DataViewSetInt16 => {
      let (_, data) = require_dataview_data(builtin.this_value)
      dataview_set_value(data, args, Int16)
    }
    DataViewSetUint16 => {
      let (_, data) = require_dataview_data(builtin.this_value)
      dataview_set_value(data, args, Uint16)
    }
    DataViewSetInt32 => {
      let (_, data) = require_dataview_data(builtin.this_value)
      dataview_set_value(data, args, Int32)
    }
    DataViewSetUint32 => {
      let (_, data) = require_dataview_data(builtin.this_value)
      dataview_set_value(data, args, Uint32)
    }
    DataViewSetBigInt64 => {
      let (_, data) = require_dataview_data(builtin.this_value)
      dataview_set_value(data, args, BigInt64)
    }
    DataViewSetBigUint64 => {
      let (_, data) = require_dataview_data(builtin.this_value)
      dataview_set_value(data, args, BigUint64)
    }
    DataViewSetFloat16 => {
      let (_, data) = require_dataview_data(builtin.this_value)
      dataview_set_value(data, args, Float16)
    }
    DataViewSetFloat32 => {
      let (_, data) = require_dataview_data(builtin.this_value)
      dataview_set_value(data, args, Float32)
    }
    DataViewSetFloat64 => {
      let (_, data) = require_dataview_data(builtin.this_value)
      dataview_set_value(data, args, Float64)
    }
    ArrayBufferByteLength => array_buffer_byte_length_value(builtin.this_value)
    ArrayBufferMaxByteLength =>
      array_buffer_max_byte_length_value(builtin.this_value)
    ArrayBufferResizable => array_buffer_resizable_value(builtin.this_value)
    ArrayBufferDetached => array_buffer_detached_value(builtin.this_value)
    SharedArrayBufferByteLength =>
      shared_array_buffer_byte_length_value(builtin.this_value)
    SharedArrayBufferMaxByteLength =>
      shared_array_buffer_max_byte_length_value(builtin.this_value)
    SharedArrayBufferGrowable =>
      shared_array_buffer_growable_value(builtin.this_value)
    ArrayBufferSlice =>
      array_buffer_slice_value(
        match builtin.this_value {
          Some(value) => value
          None => Undefined
        },
        args,
        false,
      )
    SharedArrayBufferSlice =>
      array_buffer_slice_value(
        match builtin.this_value {
          Some(value) => value
          None => Undefined
        },
        args,
        true,
      )
    ArrayBufferTransfer =>
      array_buffer_transfer_value(builtin.this_value, args, false)
    ArrayBufferTransferToFixedLength =>
      array_buffer_transfer_value(builtin.this_value, args, true)
    ArrayBufferResize => {
      let (obj, data) = require_non_shared_array_buffer(builtin.this_value)
      let size_value = if args.is_empty() { Number(0.0) } else { args[0] }
      let new_len64 = to_index_int64(size_value)
      let max_int = 2147483647
      if new_len64 > Int64::from_int(max_int) {
        return throw_range_error("invalid array buffer length")
      }
      let new_len = Int64::to_int(new_len64)
      array_buffer_resize_value(obj, data, new_len)
    }
    SharedArrayBufferGrow => {
      let (obj, data) = require_shared_array_buffer(builtin.this_value)
      let size_value = if args.is_empty() { Number(0.0) } else { args[0] }
      let new_len64 = to_index_int64(size_value)
      let max_int = 2147483647
      if new_len64 > Int64::from_int(max_int) {
        return throw_range_error("invalid array buffer length")
      }
      let new_len = Int64::to_int(new_len64)
      shared_array_buffer_grow_value(obj, data, new_len)
    }
    ArrayBufferConstructor => throw_type_error("constructor requires 'new'")
    SharedArrayBufferConstructor =>
      throw_type_error("constructor requires 'new'")
    _ => throw_type_error("invalid builtin")
  }
}
