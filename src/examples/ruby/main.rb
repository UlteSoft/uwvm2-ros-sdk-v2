require_relative "lib/order_book"

book = OrderBook.new
[["tea", 2], ["rice", 5], ["tea", 3]].each { |name, units| book.add(name, units) }
begin
  book.add("tea", -1)
rescue ArgumentError => error
  puts "rejected: #{error.message}"
end
puts book.summary
