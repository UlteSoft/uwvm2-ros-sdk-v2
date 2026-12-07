/// Fold a dynamically sized array through Swift Algorithms' indexed view.
@_cdecl("wros_swift_indexed_batch")
public func indexedBatch(_ count: Int32, _ seed: UInt64) -> UInt64 {
    let values = (0..<Int(count)).map { seed ^ (UInt64($0) &* 23) }
    var result = seed
    for (index, value) in values.indexed() {
        result = (result ^ (value &+ UInt64(index))) &* 1099511628211
    }
    return result
}
