///|
struct Buffer {
  mut data : Array[Byte]
  mut len : Int32
}

///|
pub fn Buffer::new(size : Int32) -> Buffer {
  { data: Array::make(size, 0), len: 0, }
}

///|
pub fn Buffer::op_get(self : Buffer, i : Int32) -> Int32? {
  if i < self.data.length() {
    Some(self.data[i].to_int())
  } else {
    None
  }
}

///|
pub fn Buffer::capacity(self : Buffer) -> Int32 {
  self.data.length()
}

///|
pub fn Buffer::length(self : Buffer) -> Int32 {
  self.len
}

///|
fn Buffer::expand_size(self : Buffer) -> Unit {
  let new_capacity = if self.data.length() != 0 {
    self.data.length() * 2
  } else {
    (self.data.length() + 1) * 2
  }
  let new_data : Array[Byte] = Array::make(new_capacity, 0)
  let mut index = 0
  while index < self.len {
    new_data[index] = self.data[index]
    index = index + 1
  }
  self.data = new_data
}

///|
pub fn Buffer::append_int(self : Buffer, value : Int32) -> Unit {
  let wide = value > 127 || value < -128
  let width = if wide { 4 } else { 1 }
  while self.len + width > self.data.length() {
    self.expand_size()
  }
  if wide {
    self.data[self.len] = value.asr(24).land(0xFF).to_byte()
    self.data[self.len + 1] = value.asr(16).land(0xFF).to_byte()
    self.data[self.len + 2] = value.asr(8).land(0xFF).to_byte()
    self.data[self.len + 3] = value.land(0xFF).to_byte()
    self.len = self.len + 4
  } else {
    self.data[self.len] = value.to_byte()
    self.len = self.len + 1
  }
}

///|
pub fn Buffer::truncate(self : Buffer, another : Buffer) -> Unit {
  let mut index = 0
  while index < another.len {
    if self.len >= self.data.length() {
      self.expand_size()
    }
    self.data[self.len] = another.data[index]
    self.len = self.len + 1
    index = index + 1
  }
}

///|
pub fn Buffer::clear(self : Buffer) -> Unit {
  let mut index = 0
  while index < self.len {
    self.data[index] = 0
    index = index + 1
  }
  self.len = 0
}

///|
pub fn Buffer::reset(self : Buffer, capacity : Int32) -> Unit {
  self.len = 0
  self.data = Array::make(capacity, 0)
}

///|
pub fn Buffer::to_bytes(self : Buffer) -> Bytes {
  Bytes::from_array(self.data)
}

///|
pub fn bytes_to_int(bytes : Bytes, start : Int32) -> Int32 {
  bytes[start]
  .to_int()
  .land(0xff)
  .lsl(24)
  .lor(
    bytes[start + 1]
    .to_int()
    .land(0xff)
    .lsl(16)
    .lor(
      bytes[start + 2]
      .to_int()
      .land(0xff)
      .lsl(8)
      .lor(bytes[start + 3].to_int().land(0xff)),
    ),
  )
}

///|
fn init {
  ()
}
