class OrderBook
  def initialize
    @items = {}
  end

  def add(name, units)
    raise ArgumentError, "units must be positive" unless units > 0
    @items[name] = @items.fetch(name, 0) + units
  end

  def summary
    rows = @items.keys.sort.map { |name| "#{name}=#{@items[name]}" }
    "orders: #{rows.join(", ")}; total=#{@items.values.inject(0) { |sum, n| sum + n }}"
  end
end
