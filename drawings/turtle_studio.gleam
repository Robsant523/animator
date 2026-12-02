fn draw(shape_slider: Int) -> List(Path) {
  let height = 128 + shape_slider / 2

  // Begin at the top left of TURTLE.
  let start = [
    pen_up, forward(-405), turn(-90), forward(110 + height / 2), turn(90),
  ]
  let new_row = [forward(-852), turn(90), forward(220), turn(-90)]
  let strokes = turtle(list.flatten([
    start,
    letter_t(height), letter_u(height), letter_r(height),
    letter_t(height), letter_l(height), letter_e(height),
    new_row,
    letter_s(height), letter_t(height), letter_u(height),
    letter_d(height), letter_i(height), letter_o(height),
  ]))

  let bold = list.map(strokes, fn(path) {
    Path(path.shape, path.start, path.end, 9)
  })
  gradient(bold, rgb(37, 112, 239), rgb(219, 52, 142))
}

// Start each letter at its upper left, facing right with the pen up.
// Each letter advances 142 units, including the space after it.
fn letter_t(height: Int) -> List(Command) {
  [
    pen_down, forward(100), pen_up, forward(-50), turn(90),
    pen_down, forward(height), pen_up, forward(0 - height),
    turn(-90), forward(92),
  ]
}

fn letter_u(height: Int) -> List(Command) {
  [
    turn(90), pen_down, forward(height - 20),
    turn(-45), forward(28), turn(-45), forward(60),
    turn(-45), forward(28), turn(-45), forward(height - 20),
    pen_up, turn(90), forward(42),
  ]
}

fn letter_r(height: Int) -> List(Command) {
  let half = height / 2
  let diagonal = half * 141 / 100
  [
    turn(90), pen_down, forward(height),
    pen_up, forward(0 - height), turn(-90),
    pen_down, forward(80), turn(45), forward(28),
    turn(45), forward(half - 40), turn(45), forward(28),
    turn(45), forward(80),
    pen_up, forward(half - 100), turn(-135), pen_down, forward(diagonal),
    pen_up, forward(0 - diagonal), turn(-135), forward(half),
    turn(90), forward(42 + half),
  ]
}

fn letter_l(height: Int) -> List(Command) {
  [
    turn(90), pen_down, forward(height), turn(-90), forward(100),
    pen_up, turn(-90), forward(height), turn(90), forward(42),
  ]
}

fn letter_e(height: Int) -> List(Command) {
  [
    forward(100), turn(180), pen_down, forward(100),
    turn(-90), forward(height), turn(-90), forward(100),
    pen_up, forward(-100), turn(-90), forward(height - height / 2),
    turn(90), pen_down, forward(78),
    pen_up, turn(-90), forward(height / 2), turn(90), forward(64),
  ]
}

fn letter_s(height: Int) -> List(Command) {
  let middle = height / 2 - 40
  [
    forward(100), turn(180), pen_down, forward(80),
    turn(-45), forward(28), turn(-45), forward(middle),
    turn(-45), forward(28), turn(-45), forward(60),
    turn(45), forward(28), turn(45), forward(middle),
    turn(45), forward(28), turn(45), forward(80),
    pen_up, turn(90), forward(height), turn(90), forward(142),
  ]
}

fn letter_d(height: Int) -> List(Command) {
  [
    pen_down, forward(75), turn(45), forward(35),
    turn(45), forward(height - 50), turn(45), forward(35),
    turn(45), forward(75), turn(90), forward(height),
    pen_up, turn(90), forward(142),
  ]
}

fn letter_i(height: Int) -> List(Command) {
  [
    pen_down, forward(100), pen_up, forward(-50), turn(90),
    pen_down, forward(height), pen_up, turn(90), forward(50),
    turn(180), pen_down, forward(100),
    pen_up, turn(-90), forward(height), turn(90), forward(42),
  ]
}

fn letter_o(height: Int) -> List(Command) {
  [
    forward(20), pen_down, forward(60),
    turn(45), forward(28), turn(45), forward(height - 40),
    turn(45), forward(28), turn(45), forward(60),
    turn(45), forward(28), turn(45), forward(height - 40),
    turn(45), forward(28),
    pen_up, turn(45), forward(122),
  ]
}
