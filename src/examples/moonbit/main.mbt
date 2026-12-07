fn main {
  let value = try! @json.parse("[1,2,3]")
  if value is Array(items) && items.length() == 3 {
    println("WROS MoonBit JSON items=3")
  } else {
    abort("unexpected JSON array")
  }
}
