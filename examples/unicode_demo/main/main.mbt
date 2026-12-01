///|
struct T😯(Int32)

///|
fn T😯::value(self : T😯) -> Int32 {
  self.0
}

///|
enum State😆 {
  Actif
  Inactif
}

///|
fn State😆::label(self : State😆) -> String {
  match self {
    Actif => "actif 😆"
    Inactif => "inactif"
  }
}

///|
test "Unicode identifiers and text" {
  let valeur🍀 = T😯(3)
  inspect(valeur🍀.value(), content="3")
  inspect(State😆::Actif.label(), content="actif 😆")
  inspect(State😆::Inactif.label(), content="inactif")
}
