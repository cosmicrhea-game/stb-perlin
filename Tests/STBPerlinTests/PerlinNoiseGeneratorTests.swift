import Testing

@testable import STBPerlin

struct PerlinNoiseGeneratorTests {
  @Test
  func testStaticNoiseDeterministicForSameInput() {
    let a = PerlinNoiseGenerator.noise(x: 0.1, y: 0.2, z: 0.3)
    let b = PerlinNoiseGenerator.noise(x: 0.1, y: 0.2, z: 0.3)
    #expect(a == b)
  }

  @Test
  func testSeededEqualsUnseededWhenSeedIsZero() {
    let seeded = PerlinNoiseGenerator(seed: 0)
    let a = seeded.noise(x: 0.25, y: 0.5, z: 0.75)
    let b = PerlinNoiseGenerator.noise(x: 0.25, y: 0.5, z: 0.75)
    #expect(a == b)
  }

  @Test
  func testDifferentSeedsProduceDifferentValues() {
    let gen1 = PerlinNoiseGenerator(seed: 1)
    let gen2 = PerlinNoiseGenerator(seed: 2)
    var numDifferent = 0
    for i in 0..<16 {
      let t = Float(i) * 0.137
      let v1 = gen1.noise(x: t, y: t * 0.5, z: t * 1.3)
      let v2 = gen2.noise(x: t, y: t * 0.5, z: t * 1.3)
      if v1 != v2 { numDifferent += 1 }
    }
    #expect(numDifferent > 0)
  }

  @Test
  func testValueRangeReasonable() {
    // Perlin noise typically falls in [-1, 1]. Implementation may vary slightly,
    // so we allow a small epsilon outside the range to avoid false failures.
    let gen = PerlinNoiseGenerator(seed: 42)
    for i in 0..<64 {
      let t = Float(i) * 0.073
      let v = gen.noise(x: t, y: t * 0.33, z: t * 1.11)
      #expect(v >= -1.5 && v <= 1.5)
    }
  }

  @Test
  func testWrapPeriodicity() {
    // With wrap=256, values at x and x+256 should match.
    let wrap: Int32 = 256
    let x: Float = 12.34
    let y: Float = 56.78
    let z: Float = 90.12
    let a = PerlinNoiseGenerator.noise(x: x, y: y, z: z, xWrap: wrap, yWrap: wrap, zWrap: wrap)
    let b = PerlinNoiseGenerator.noise(
      x: x + Float(wrap), y: y, z: z, xWrap: wrap, yWrap: wrap, zWrap: wrap)
    #expect(a == b)
  }
}
