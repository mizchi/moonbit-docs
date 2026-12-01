///|
#external
type Canvas_ctx

///|
extern "wasm" fn Canvas_ctx::begin_path(self : Canvas_ctx) -> Unit = "canvas" "begin_path"

///|
extern "wasm" fn Canvas_ctx::clear_rect(
  self : Canvas_ctx,
  x : Double,
  y : Double,
  w : Double,
  h : Double,
) -> Unit = "canvas" "clear_rect"

///|
extern "wasm" fn Canvas_ctx::move_to(
  self : Canvas_ctx,
  x : Double,
  y : Double,
) -> Unit = "canvas" "move_to"

///|
extern "wasm" fn Canvas_ctx::line_to(
  self : Canvas_ctx,
  x : Double,
  y : Double,
) -> Unit = "canvas" "line_to"

///|
extern "wasm" fn Canvas_ctx::stroke(self : Canvas_ctx) -> Unit = "canvas" "stroke"

///|
extern "wasm" fn sqrt(x : Double) -> Double = "canvas" "sqrt"

///|
extern "wasm" fn cos(x : Double) -> Double = "canvas" "cos"

///|
fn get_pi() -> Double = "canvas" "get_pi"

///|
fn koch(
  ctx : Canvas_ctx,
  x1 : Double,
  y1 : Double,
  x2 : Double,
  y2 : Double,
  n : Double,
  m : Double,
) -> Unit {
  ctx.clear_rect(0.0, 0.0, 400.0, 400.0)
  let x3 = (x2 - x1) / 3.0 + x1
  let y3 = (y2 - y1) / 3.0 + y1
  let x4 = (x2 - x1) / 3.0 * 2.0 + x1
  let y4 = (y2 - y1) / 3.0 * 2.0 + y1
  let x5 = x3 + (x2 - x1 - (y2 - y1) * sqrt(3.0)) / 6.0
  let y5 = y3 + ((x2 - x1) * sqrt(3.0) + (y2 - y1)) / 6.0
  let n = n + 1.0
  if n == m {
    ctx.move_to(x1, y1)
    ctx.line_to(x3, y3)
    ctx.line_to(x5, y5)
    ctx.line_to(x4, y4)
    ctx.line_to(x2, y2)
    ctx.stroke()
    return
  }
  koch(ctx, x1, y1, x3, y3, n, m)
  koch(ctx, x3, y3, x5, y5, n, m)
  koch(ctx, x5, y5, x4, y4, n, m)
  koch(ctx, x4, y4, x2, y2, n, m)
}

///|
pub fn draw(ctx : Canvas_ctx, deep : Double) -> Unit {
  ctx.begin_path()
  let y = 80.0 + cos(get_pi() / 6.0) * 200.0
  koch(ctx, 150.0, y, 250.0, 80.0, 0.0, deep)
  koch(ctx, 250.0, 80.0, 50.0, 80.0, 0.0, deep)
  koch(ctx, 50.0, 80.0, 150.0, y, 0.0, deep)
}
