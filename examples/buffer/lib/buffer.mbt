///|
pub struct Buffer[T] {
  mut cap : Int32
  mut len : Int32
  mut data : Array[T]
}

///|
pub fn[T : Default] Buffer::new(capacity : Int32) -> Buffer[T] {
  { cap: capacity, len: 0, data: Array::make(capacity, T::default()), }
}

///|
pub fn[T] Buffer::capacity(self : Buffer[T]) -> Int32 {
  self.cap
}

///|
pub fn[T] Buffer::length(self : Buffer[T]) -> Int32 {
  self.len
}

///|
pub fn[T] Buffer::op_get(self : Buffer[T], i : Int32) -> T? {
  if i < self.cap {
    Some(self.data[i])
  } else {
    None
  }
}

///|
fn[T : Default] Buffer::expand_size(self : Buffer[T]) -> Unit {
  let new_capacity = if self.cap != 0 {
    self.cap * 2
  } else {
    (self.cap + 1) * 2
  }
  self.cap = new_capacity
  let new_data = Array::make(new_capacity, T::default())
  let mut index = 0
  while index < self.len {
    new_data[index] = self.data[index]
    index = index + 1
  }
  self.data = new_data
}

///|
pub fn[T : Default] Buffer::append(self : Buffer[T], value : T) -> Unit {
  if self.len >= self.cap {
    self.expand_size()
  }
  self.data[self.len] = value
  self.len = self.len + 1
}

///|
pub fn[T : Default] Buffer::truncate(
  self : Buffer[T],
  another : Buffer[T],
) -> Unit {
  let mut index = 0
  while index < another.len {
    if self.len >= self.cap {
      self.expand_size()
    }
    self.data[self.len] = another.data[index]
    self.len = self.len + 1
    index = index + 1
  }
}

///|
pub fn[T : Default] Buffer::clear(self : Buffer[T]) -> Unit {
  let mut index = 0
  while index < self.len {
    self.data[index] = T::default()
    index = index + 1
  }
  self.len = 0
}

///|
pub fn[T : Default] Buffer::reset(self : Buffer[T], capacity : Int32) -> Unit {
  self.cap = capacity
  self.len = 0
  self.data = Array::make(capacity, T::default())
}

///|
pub fn[T : Show] Buffer::println(self : Buffer[T]) -> Unit {
  let mut index = 0
  println('[')
  while index < self.len {
    println(self.data[index].to_string())
    index = index + 1
    if index < self.len {
      println(',')
    }
  }
  println(']')
}

///|
fn init {
  ()
}
