// fn newCanvas(w: Int, h: Int) -> Int= "canvas""newCanvas"

// fn updateCanvas(id: Int, )

///|
#external
type Canvas_ctx

///|
extern "wasm" fn Canvas_ctx::set_stroke_color(
  self : Canvas_ctx,
  color : Int32,
) -> Unit = "canvas" "set_stroke_color"

///|
extern "wasm" fn Canvas_ctx::set_line_width(
  self : Canvas_ctx,
  width : Double,
) -> Unit = "canvas" "set_line_width"

///|
extern "wasm" fn Canvas_ctx::stroke_rect(
  self : Canvas_ctx,
  x : Int32,
  y : Int32,
  width : Int32,
  height : Int32,
) -> Unit = "canvas" "stroke_rect"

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
pub fn draw(canvas : Canvas_ctx, snake : GameState) -> Unit {
  let mut c = 0

  // draw backgroud
  while c < grid_col_count {
    canvas.set_fill_style(0)
    canvas.fill_rect(c, 0, 1, grid_row_count)
    c = c + 1
  }

  draw_piece(canvas, snake.grid, (0, 0))
}

///|
pub fn draw_piece(
  canvas : Canvas_ctx,
  matrix : Array[Int32],
  offset : (Int32, Int32),
) -> Unit {
  let mut r = 0
  let mut c = 0
  let mut c0 = 0
  while c < matrix.length() {
    if matrix[c] == 0 {
      c = c + 1
      continue
    }
    c0 = c % grid_col_count
    r = c / grid_col_count
    canvas.set_fill_style(matrix[c] + 1)
    canvas.fill_rect(offset.0 + c0, r, 1, 1)
    canvas.set_stroke_color(1)
    canvas.set_line_width(0.1)
    canvas.stroke_rect(c0, r, 1, 1)
    c = c + 1
  }
}
