///|
struct ArrayBufferData {
  mut bytes : Array[Byte]
  mut detached : Bool
  shared : Bool
  max_byte_length : Int32
  resizable : Bool
}

///|
struct DataViewData {
  buffer : ObjectValue
  byte_offset : Int32
  byte_length : Int32
  length_tracking : Bool
}
