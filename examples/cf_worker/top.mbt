///|
#export_name("fib")
pub fn fib(n : Int32) -> Int64 {
  for a = 0L, b = 1L, remaining = n {
    if remaining == 0 {
      break a
    }
    continue b, a + b, remaining - 1
  }
}
