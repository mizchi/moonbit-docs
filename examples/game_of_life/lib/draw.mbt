///|
#external
type Canvas_ctx

///|
extern "wasm" fn Canvas_ctx::set_stroke_color(
  self : Canvas_ctx,
  color : Int32,
) -> Unit = "canvas" "set_stroke_color"

///|
extern "wasm" fn Canvas_ctx::move_to(
  self : Canvas_ctx,
  x : Int32,
  y : Int32,
) -> Unit = "canvas" "move_to"

///|
extern "wasm" fn Canvas_ctx::line_to(
  self : Canvas_ctx,
  x : Int32,
  y : Int32,
) -> Unit = "canvas" "line_to"

///|
extern "wasm" fn Canvas_ctx::begin_path(self : Canvas_ctx) -> Unit = "canvas" "begin_path"

///|
extern "wasm" fn Canvas_ctx::stroke(self : Canvas_ctx) -> Unit = "canvas" "stroke"

///|
extern "wasm" fn Canvas_ctx::fill_rect(
  self : Canvas_ctx,
  x : Int32,
  y : Int32,
  width : Int32,
  height : Int32,
) -> Unit = "canvas" "fill_rect"

///|
extern "wasm" fn Canvas_ctx::set_fill_style(
  self : Canvas_ctx,
  color : Int32,
) -> Unit = "canvas" "set_fill_style"

///|
let cell_size = 5

///|
pub fn draw_grid(canvas : Canvas_ctx) -> Unit {
  canvas.begin_path()
  canvas.set_stroke_color(0xcccccc)
  let mut i = 0
  while i <= 64 {
    canvas.move_to(i * (cell_size + 1) + 1, 0)
    canvas.line_to(i * (cell_size + 1) + 1, (cell_size + 1) * 64 + 1)
    i = i + 1
  }
  let mut j = 0
  while j <= 64 {
    canvas.move_to(0, j * (cell_size + 1) + 1)
    canvas.line_to((cell_size + 1) * 64 + 1, j * (cell_size + 1) + 1)
    j = j + 1
  }
  canvas.stroke()
}

///|
pub fn draw_cell(
  canvas : Canvas_ctx,
  universe : Universe,
  dead : Int32,
  alive : Int32,
) -> Unit {
  canvas.begin_path()
  let mut row = 0
  while row < 64 {
    let mut col = 0
    while col < 64 {
      let idx = universe.get_index(row, col)
      let color = if universe.get_cell(idx) == 0 { dead } else { alive }
      canvas.set_fill_style(color)
      canvas.fill_rect(col * 6 + 1, row * 6 + 1, 5, 5)
      col = col + 1
    }
    row = row + 1
  }
  canvas.stroke()
}
