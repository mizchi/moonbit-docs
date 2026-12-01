///|
pub fn get_head(cur : @list.List[Position]) -> Position {
  match cur {
    Empty => { x: 0, y: 0, }
    More(x, tail=_) => x
  }
}

///|
pub fn get_tail(cur : @list.List[Position]) -> Position {
  fn go(list : @list.List[Position]) -> Position {
    match list {
      Empty => { x: 0, y: 0, }
      More(x, tail=Empty) => x
      More(_, tail=xs) => go(xs)
    }
  }

  go(cur)
}

///|
pub fn delete_tail(cur : @list.List[Position]) -> @list.List[Position] {
  fn go(list : @list.List[Position]) -> @list.List[Position] {
    match list {
      Empty => @list.List([])
      More(_, tail=Empty) => @list.List([])
      More(x, tail=xs) => go(xs).prepend(x)
    }
  }

  go(cur)
}

///|
pub fn[T] length(now : @list.List[T]) -> Int32 {
  match now {
    Empty => 0
    More(_, tail=n) => 1 + length(n)
  }
}
