///|
priv struct ShapeEntry {
  name : String
  writable : Bool
  enumerable : Bool
  configurable : Bool
}

///|
priv struct Shape {
  id : Int32
  entries : Array[ShapeEntry]
  entry_map : Map[String, Int32]
  transitions : Map[String, ShapeTransitions]
}

///|
priv enum PropSlot {
  Data(Value)
  Accessor(Value, Value)
}

///|
priv struct ShapeTransitions {
  add : Array[Shape?]
  update : Array[Shape?]
  remove : Array[Shape?]
}

///|
priv struct PropsDict {
  map : Map[String, Property]
  order : Array[String]
}

///|
priv enum PropsRepr {
  Shape(Shape, Array[PropSlot])
  Dict(PropsDict)
}

///|
struct Props {
  mut repr : PropsRepr
  mut version : Int32
}

///|
const PROPS_DICT_THRESHOLD : Int32 = 256

///|
fn clone_shape_entries(entries : Array[ShapeEntry]) -> Array[ShapeEntry] {
  let out : Array[ShapeEntry] = []
  for entry in entries {
    out.push(entry)
  }
  out
}

///|
fn shape_new(entries : Array[ShapeEntry]) -> Shape {
  let map = Map::Map([])
  let mut index = 0
  for entry in entries {
    map.set(entry.name, index)
    index = index + 1
  }
  { id: alloc_id(), entries, entry_map: map, transitions: Map([]), }
}

///|
let empty_shape_ref : Ref[Shape?] = Ref(None)

///|
fn set_shape_ref(cell : Ref[Shape?], value : Shape?) -> Unit {
  cell.update(fn(_) { value })
}

///|
fn get_shape_ref(cell : Ref[Shape?]) -> Shape? {
  let mut value : Shape? = None
  cell.update(fn(current) {
    value = current
    current
  })
  value
}

///|
fn empty_shape() -> Shape {
  match get_shape_ref(empty_shape_ref) {
    Some(shape) => shape
    None => {
      let shape = shape_new([])
      set_shape_ref(empty_shape_ref, Some(shape))
      shape
    }
  }
}

///|
fn props_shape_cache_clear() -> Unit {
  set_shape_ref(empty_shape_ref, None)
}

///|
fn prop_attr_bits(
  writable : Bool,
  enumerable : Bool,
  configurable : Bool,
) -> Int32 {
  let mut bits = 0
  if writable {
    bits = bits + 1
  }
  if enumerable {
    bits = bits + 2
  }
  if configurable {
    bits = bits + 4
  }
  bits
}

///|
fn shape_transitions_new() -> ShapeTransitions {
  {
    add: Array::make(8, None),
    update: Array::make(8, None),
    remove: Array::make(1, None),
  }
}

///|
fn shape_transitions_for_name(shape : Shape, name : String) -> ShapeTransitions {
  match shape.transitions.get(name) {
    Some(value) => value
    None => {
      let fresh = shape_transitions_new()
      shape.transitions.set(name, fresh)
      fresh
    }
  }
}

///|
fn shape_transition_add(
  shape : Shape,
  name : String,
  writable : Bool,
  enumerable : Bool,
  configurable : Bool,
) -> Shape {
  let bits = prop_attr_bits(writable, enumerable, configurable)
  let transitions = shape_transitions_for_name(shape, name)
  match transitions.add[bits] {
    Some(next) => next
    None => {
      let entries = clone_shape_entries(shape.entries)
      entries.push({ name, writable, enumerable, configurable, })
      let next = shape_new(entries)
      transitions.add[bits] = Some(next)
      next
    }
  }
}

///|
fn shape_transition_update(
  shape : Shape,
  name : String,
  writable : Bool,
  enumerable : Bool,
  configurable : Bool,
) -> Shape {
  let bits = prop_attr_bits(writable, enumerable, configurable)
  let transitions = shape_transitions_for_name(shape, name)
  match transitions.update[bits] {
    Some(next) => next
    None => {
      let entries = clone_shape_entries(shape.entries)
      match shape.entry_map.get(name) {
        Some(index) =>
          if index >= 0 && index < entries.length() {
            entries[index] = { name, writable, enumerable, configurable, }
          }
        None => ()
      }
      let next = shape_new(entries)
      transitions.update[bits] = Some(next)
      next
    }
  }
}

///|
fn shape_transition_remove(shape : Shape, name : String) -> Shape {
  let transitions = shape_transitions_for_name(shape, name)
  match transitions.remove[0] {
    Some(next) => next
    None => {
      let entries : Array[ShapeEntry] = []
      for entry in shape.entries {
        if entry.name != name {
          entries.push(entry)
        }
      }
      let next = if entries.is_empty() {
        empty_shape()
      } else {
        shape_new(entries)
      }
      transitions.remove[0] = Some(next)
      next
    }
  }
}

///|
fn slot_from_property(prop : Property) -> PropSlot {
  if prop.getter is Some(_) || prop.setter is Some(_) {
    let getter = match prop.getter {
      Some(value) => value
      None => Undefined
    }
    let setter = match prop.setter {
      Some(value) => value
      None => Undefined
    }
    Accessor(getter, setter)
  } else {
    Data(prop.value)
  }
}

///|
fn property_from_entry_slot(entry : ShapeEntry, slot : PropSlot) -> Property {
  match slot {
    Data(value) =>
      {
        value,
        writable: entry.writable,
        enumerable: entry.enumerable,
        configurable: entry.configurable,
        getter: None,
        setter: None,
      }
    Accessor(getter, setter) =>
      {
        value: Undefined,
        writable: entry.writable,
        enumerable: entry.enumerable,
        configurable: entry.configurable,
        getter: Some(getter),
        setter: Some(setter),
      }
  }
}

///|
fn props_new() -> Props {
  { repr: Shape(empty_shape(), []), version: 0, }
}

///|
fn props_is_empty(props : Props) -> Bool {
  match props.repr {
    Shape(shape, _) => shape.entries.is_empty()
    Dict(dict) => dict.map.is_empty()
  }
}

///|
fn props_has_only_length(props : Props) -> Bool {
  match props.repr {
    Shape(shape, _) =>
      shape.entries.length() == 1 && shape.entries[0].name == "length"
    Dict(dict) => dict.order.length() == 1 && dict.order[0] == "length"
  }
}

///|
fn props_get(props : Props, name : String) -> Property? {
  match props.repr {
    Shape(shape, slots) =>
      match shape.entry_map.get(name) {
        Some(index) =>
          if index >= 0 && index < slots.length() {
            let entry = shape.entries[index]
            let slot = slots[index]
            Some(property_from_entry_slot(entry, slot))
          } else {
            None
          }
        None => None
      }
    Dict(dict) => dict.map.get(name)
  }
}

///|
fn props_get_value_with_receiver(
  props : Props,
  name : String,
  receiver : Value,
) -> Value? raise {
  match props.repr {
    Shape(shape, slots) =>
      match shape.entry_map.get(name) {
        Some(index) =>
          if index >= 0 && index < slots.length() {
            match slots[index] {
              Data(value) => Some(value)
              Accessor(getter, _) =>
                Some(
                  match getter {
                    Undefined | Null => Undefined
                    _ => call_value_with_this(getter, [], receiver)
                  },
                )
            }
          } else {
            None
          }
        None => None
      }
    Dict(dict) =>
      match dict.map.get(name) {
        Some(prop) =>
          Some(
            match prop.getter {
              Some(getter) =>
                match getter {
                  Undefined | Null => Undefined
                  _ => call_value_with_this(getter, [], receiver)
                }
              None => prop.value
            },
          )
        None => None
      }
  }
}

///|
fn props_contains(props : Props, name : String) -> Bool {
  match props.repr {
    Shape(shape, _) => shape.entry_map.contains(name)
    Dict(dict) => dict.map.contains(name)
  }
}

///|
fn props_iter(props : Props, f : (String, Property) -> Unit) -> Unit {
  match props.repr {
    Shape(shape, slots) => {
      let entries = shape.entries
      let mut index = 0
      let count = entries.length()
      while index < count && index < slots.length() {
        let entry = entries[index]
        let slot = slots[index]
        f(entry.name, property_from_entry_slot(entry, slot))
        index = index + 1
      }
    }
    Dict(dict) =>
      for name in dict.order {
        match dict.map.get(name) {
          Some(prop) => f(name, prop)
          None => ()
        }
      }
  }
}

///|
fn props_set_data_slot_value(
  props : Props,
  index : Int32,
  value : Value,
) -> Bool {
  match props.repr {
    Shape(shape, slots) =>
      if index >= 0 && index < slots.length() {
        let entry = shape.entries[index]
        match slots[index] {
          Data(old) =>
            if entry.writable {
              rc_replace_value(old, value)
              slots[index] = Data(value)
              props.repr = Shape(shape, slots)
              props.version = props.version + 1
              true
            } else {
              false
            }
          _ => false
        }
      } else {
        false
      }
    _ => false
  }
}

///|
fn props_iter_raise(
  props : Props,
  f : (String, Property) -> Unit raise,
) -> Unit raise {
  match props.repr {
    Shape(shape, slots) => {
      let entries = shape.entries
      let mut index = 0
      let count = entries.length()
      while index < count && index < slots.length() {
        let entry = entries[index]
        let slot = slots[index]
        let _ = f(entry.name, property_from_entry_slot(entry, slot))
        index = index + 1
      }
    }
    Dict(dict) =>
      for name in dict.order {
        match dict.map.get(name) {
          Some(prop) => {
            let _ = f(name, prop)
          }
          None => ()
        }
      }
  }
}

///|
fn props_reset_empty(props : Props) -> Unit {
  props.repr = Shape(empty_shape(), [])
  props.version = props.version + 1
}

///|
fn props_convert_to_dict(props : Props) -> Unit {
  match props.repr {
    Dict(_) => ()
    Shape(shape, slots) => {
      let map : Map[String, Property] = Map([])
      let order : Array[String] = []
      let entries = shape.entries
      let mut index = 0
      let count = entries.length()
      while index < count && index < slots.length() {
        let entry = entries[index]
        let slot = slots[index]
        let prop = property_from_entry_slot(entry, slot)
        map.set(entry.name, prop)
        order.push(entry.name)
        index = index + 1
      }
      props.repr = Dict({ map, order, })
    }
  }
}
