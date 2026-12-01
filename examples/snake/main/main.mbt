///|
pub fn new() -> @lib.GameState {
  return @lib.new()
}

///|
pub fn step(game : @lib.GameState, a : Int32) -> Unit {
  game.tran_step(a)
}

///|
pub fn draw(canvas : @lib.Canvas_ctx, game : @lib.GameState) -> Unit {
  @lib.draw(canvas, game)
}

///|
fn main {
  ()
}
