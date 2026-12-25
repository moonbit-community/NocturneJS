///|
pub struct ArrayValue {
  id : Int32
  elements : Array[Value?]
  mut proto : Value?
  props : Props
  mut typed_array_data : TypedArrayData?
  mut extensible : Bool
}

///|
pub impl Debug for ArrayValue with fn to_repr(_) {
  Repr::literal("[object Array]")
}

///|
pub impl ToJson for ArrayValue with fn to_json(self) {
  let _ = self
  Json::string("[object Array]")
}

///|
pub struct ArgumentsValue {
  id : Int32
  env : Env
  params : Array[String]
  mapped : Array[Bool]
  elements : Array[Value?]
  props : Props
  mut proto : Value?
  mut extensible : Bool
}

///|
pub impl Debug for ArgumentsValue with fn to_repr(_) {
  Repr::literal("[object Arguments]")
}

///|
pub impl ToJson for ArgumentsValue with fn to_json(self) {
  let _ = self
  Json::string("[object Arguments]")
}
