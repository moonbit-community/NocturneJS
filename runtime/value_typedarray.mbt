///|
#derive(Eq, Debug, ToJson)
enum TypedArrayKind {
  Uint8
  Int8
  Uint16
  Int16
  Uint32
  Int32
  BigInt64
  BigUint64
  Float16
  Float32
  Float64
  Uint8Clamped
}

///|
struct TypedArrayData {
  kind : TypedArrayKind
  buffer : ObjectValue
  byte_offset : Int32
  length : Int32
  length_tracking : Bool
  bytes_per_element : Int32
}
