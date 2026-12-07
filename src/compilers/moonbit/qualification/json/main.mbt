///|
/// Parse and check official MoonBit core JSON in repeated software runs.
fn main {
  let input = "{\"name\":\"sdk\",\"items\":[true,null,false]}"
  for _ in 0..<6 {
    let begin = @env.now()
    let mut total = 0
    for _ in 0..<4096 {
      let packet = try! @json.parse(input)
      if packet is Object({ "name": String("sdk"), "items": Array(items), .. }) {
        if items.length() == 3 && items[0] is True && items[1] is Null && items[2] is False {
          total += items.length()
        }
      }
    }
    let elapsed = @env.now() - begin
    if total != 12288 {
      abort("JSON result differs from the expected values")
    }
    println("moonbit-json value=\{total} ms=\{elapsed}")
  }
}
