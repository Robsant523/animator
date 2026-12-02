fn draw(shape_slider: Int) -> List(Path) {
  let height = 128 + shape_slider / 2
  let middle = height / 2 - 40

  let strokes = turtle([
    // S
    pen_up, forward(-305), turn(-90), forward(height / 2),
    turn(-90), pen_down,
    forward(80), turn(-45), forward(28), turn(-45), forward(middle),
    turn(-45), forward(28), turn(-45), forward(60),
    turn(45), forward(28), turn(45), forward(middle),
    turn(45), forward(28), turn(45), forward(80),

    // T
    pen_up, turn(180), forward(142), turn(-90), forward(height),
    turn(90), pen_down, forward(100),
    pen_up, forward(-50), turn(90), pen_down, forward(height),

    // U
    pen_up, turn(-90), forward(92), turn(-90), forward(height),
    turn(180), pen_down, forward(height - 20),
    turn(-45), forward(28), turn(-45), forward(60),
    turn(-45), forward(28), turn(-45), forward(height - 20),

    // D
    pen_up, turn(90), forward(42), pen_down, forward(75),
    turn(45), forward(35), turn(45), forward(height - 50),
    turn(45), forward(35), turn(45), forward(75),
    turn(90), forward(height),

    // I
    pen_up, turn(90), forward(142), pen_down, forward(100),
    pen_up, forward(-50), turn(90), pen_down, forward(height),
    pen_up, turn(90), forward(50), turn(180), pen_down, forward(100),

    // O
    pen_up, forward(62), turn(-90), forward(height), turn(90), pen_down,
    forward(60), turn(45), forward(28), turn(45), forward(height - 40),
    turn(45), forward(28), turn(45), forward(60),
    turn(45), forward(28), turn(45), forward(height - 40),
    turn(45), forward(28),
  ])

  let bold = list.map(strokes, fn(path) {
    Path(path.shape, path.start, path.end, 9)
  })
  gradient(bold, rgb(37, 112, 239), rgb(219, 52, 142))
}
