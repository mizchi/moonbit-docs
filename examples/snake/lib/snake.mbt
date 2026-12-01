///|
let grid_row_count = 20

///|
let grid_col_count = 20

///|
#derive(Eq)
enum Direction {
  Up
  Down
  Left
  Right
  Default
}

///|
enum GridType {
  Body
  Food
  Default
}

// enum Action{
//   1
//   2
//   3
//   4
//   5
// }

///|
pub fn GridType::grid_num(self : GridType) -> Int32 {
  match self {
    Body => 1
    Food => 2
    Default => 0
  }
}

///|
pub fn Direction::dir_posi(self : Direction) -> Position {
  match self {
    Up => { x: 0, y: -1, }
    Down => { x: 0, y: 1, }
    Left => { x: -1, y: 0, }
    Right => { x: 1, y: 0, }
    Default => { x: 0, y: 0, }
  }
}

///|
struct Position {
  mut x : Int32
  mut y : Int32
}

///|
struct GameState {
  mut grid : Array[Int32]
  mut body : @list.List[Position]
  mut dir : Direction
}

///|
pub fn GameState::initialize(self : GameState) -> Unit {
  self.grid = Array::make(grid_row_count * grid_col_count, 0)
  self.dir = Up

  self.body = @list.List::singleton({
    x: grid_col_count / 2,
    y: grid_col_count / 2,
  })
  self.grid[grid_col_count / 2 * grid_col_count + grid_col_count / 2] = 1

  self.generate_Food()
}

///|
fn GameState::setGridType(self : GameState, p : Position, t : GridType) -> Unit {
  self.grid[p.y * grid_col_count + p.x] = t.grid_num()
}

///|
extern "wasm" fn random() -> Double = "Math" "random"

///|
extern "wasm" fn floor(i : Double) -> Int32 = "Math" "floor"

///|
fn GameState::generate_Food(self : GameState) -> Unit {
  while true {
    let i : Int32 = floor(random() * 20.0)
    let j : Int32 = floor(random() * 20.0)

    if self.grid[j * grid_col_count + i] == GridType::grid_num(Default) {
      self.setGridType({ x: i, y: j, }, Food)
      return
    }
  }
}

///|
fn GameState::go_step(self : GameState) -> Unit {
  // if (prev == Up && self.dir == Down) ||  (prev == Down && self.dir == Up) || (prev == Left && self.dir == Right) || (prev == Right && self.dir == Left){
  //   self.dir = prev
  // }
  let head : Position = get_head(self.body)
  let newHead : Position = { x: head.x, y: head.y, }

  newHead.x = self.dir.dir_posi().x + newHead.x
  newHead.y = self.dir.dir_posi().y + newHead.y

  newHead.x = (newHead.x + grid_col_count) % grid_col_count
  newHead.y = (newHead.y + grid_col_count) % grid_col_count

  if self.grid[newHead.y * grid_col_count + newHead.x] == 1 {
    self.initialize()
    return
  } else if self.grid[newHead.y * grid_col_count + newHead.x] == 2 {
    self.setGridType(newHead, Body)
    self.body = self.body.prepend(newHead)
    self.generate_Food()
  } else {
    self.setGridType(newHead, Body)
    self.body = self.body.prepend(newHead)
    self.setGridType(get_tail(self.body), Default)
    self.body = delete_tail(self.body)
  }
}

///|
pub fn GameState::step(self : GameState, action : Direction) -> Unit {
  match action {
    // move up
    Up =>
      if self.body.length() == 1 {
        self.dir = Up
      } else if self.dir == Left || self.dir == Right || self.dir == Up {
        self.dir = Up
      } else {
        self.dir = self.dir
      }

    // move down
    Down =>
      if self.body.length() == 1 {
        self.dir = Down
      } else if self.dir == Left || self.dir == Right || self.dir == Down {
        self.dir = Down
      } else {
        self.dir = self.dir
      }

    // move left
    Left =>
      if self.body.length() == 1 {
        self.dir = Left
      } else if self.dir == Up || self.dir == Left || self.dir == Down {
        self.dir = Left
      } else {
        self.dir = self.dir
      }

    // move right
    Right =>
      if self.body.length() == 1 {
        self.dir = Right
      } else if self.dir == Up || self.dir == Right || self.dir == Down {
        self.dir = Right
      } else {
        self.dir = self.dir
      }
    _ => self.dir = self.dir
  }

  self.go_step()
}

///|
pub fn GameState::tran_step(self : GameState, a : Int32) -> Unit {
  let mut action : Direction = Default
  match a {
    1 => action = Up
    2 => action = Down
    3 => action = Left
    4 => action = Right
    _ => action = Default
  }

  self.step(action)
}

///|
pub fn new() -> GameState {
  let game : GameState = { grid: [], body: @list.List([]), dir: Up, }
  game.initialize()
  game
}
