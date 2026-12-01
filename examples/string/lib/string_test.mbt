///|
test {
  let arr = split("a.b.c.e.f.g.h.i.j.k.l.m.n", '.')
  assert_eq(arr, [
    "a", "b", "c", "e", "f", "g", "h", "i", "j", "k", "l", "m", "n",
  ])
  assert_eq(sub_string("Hello World", 3, 7), Some("lo W"))
  "Hello World" |> index_of("Wo") |> assert_eq(Some(6))
  "Hello World World Hello" |> last_index_of("Wo") |> assert_eq(Some(12))
  assert_true(contains("Hello World", "Wo"))
  let arr = to_char_array("HelloWorld")
  assert_eq(arr, ['H', 'e', 'l', 'l', 'o', 'W', 'o', 'r', 'l', 'd'])
  assert_eq(char_at("abcde", 4), Some('e'))
  assert_eq(trim("   abcde   ", ' '), "abcde")
}

///|
test "character offsets for supplementary Unicode" {
  assert_eq(split("😀:λ:", ':'), ["😀", "λ", ""])
  assert_eq(sub_string("a😀λ", 1, 2), Some("😀"))
  assert_eq(index_of("😀a😀λ", "λ"), Some(3))
  assert_eq(last_index_of("😀a😀λ", "😀"), Some(2))
  assert_eq(char_at("😀λ", 1), Some('λ'))
}
