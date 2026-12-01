///|
pub fn split(s : String, sep : Char) -> (Array[String], Int32) {
  let parts = s.split(sep.to_string()).map(part => part.to_owned()).collect()
  (parts, parts.length() - 1)
}

///|
pub fn sub_string(s : String, start : Int32, end : Int32) -> String? {
  let chars = s.to_array()
  if start < 0 || start > end || end > chars.length() {
    None
  } else {
    Some(String::from_array(chars[start:end]))
  }
}

///|
pub fn trim(s : String, removed : Char) -> String {
  s.trim(chars=removed.to_string()).to_owned()
}

///|
pub fn index_of(s : String, pattern : String) -> Int32? {
  s.find(pattern).map(offset => s.exact_view(end=offset).iter().count())
}

///|
pub fn last_index_of(s : String, pattern : String) -> Int32? {
  s.rev_find(pattern).map(offset => s.exact_view(end=offset).iter().count())
}

///|
pub fn contains(s : String, sub : String) -> Bool {
  s.contains(sub)
}

///|
pub fn char_at(s : String, pos : Int32) -> Char? {
  s.to_array().get(pos)
}

///|
pub fn to_char_array(s : String) -> Array[Char] {
  s.to_array()
}

///|
pub struct Iterator {
  mut index : Int32
  length : Int32
  data : Array[Char]
}

///|
pub fn iter(s : String) -> Iterator {
  let data = s.to_array()
  { index: 0, length: data.length(), data, }
}

///|
pub fn Iterator::next(self : Iterator) -> Char? {
  if self.index == self.length {
    return None
  }
  let c = self.data[self.index]
  self.index += 1
  Some(c)
}
