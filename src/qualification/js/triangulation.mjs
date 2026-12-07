/** Compare the area of Earcut's returned triangles with the input polygon. */
import earcut from "./earcut.js";

function triangulate(side) {
    const points = new Float64Array([0, 0, side, 0, side, side, 0, side,
                                     2, 2, 2, 6, 6, 6, 6, 2]);
    const triangles = earcut(points, [4], 2);
    if (triangles.length !== 24) throw new Error("expected eight triangles");
    let doubleArea = 0;
    let proof = 0;
    for (let i = 0; i < triangles.length; i += 3) {
        const [a, b, c] = triangles.slice(i, i + 3).map(index => index * 2);
        const cross = (points[b] - points[a]) * (points[c + 1] - points[a + 1]) -
                      (points[b + 1] - points[a + 1]) * (points[c] - points[a]);
        doubleArea += Math.abs(cross);
        proof = (Math.imul(proof, 31) + a + 3 * b + 5 * c) >>> 0;
    }
    if (doubleArea !== 2 * (side * side - 16)) throw new Error("incorrect area");
    return (doubleArea ^ proof) >>> 0;
}

for (let batch = 0; batch < 5; ++batch) {
    const start = Date.now();
    let result = 0n;
    for (let i = 0; i < 256; ++i)
        result += BigInt(triangulate(10 + (i + batch) % 37));
    console.log("earcut proof=" + result + " ms=" + (Date.now() - start));
}
