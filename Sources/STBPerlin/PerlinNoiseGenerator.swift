import CSTBPerlin
import Foundation

public struct PerlinNoiseGenerator {
  public let seed: Int32

  public init(seed: Int32) {
    self.seed = seed
  }

  public func noise(
    x: Float, y: Float, z: Float, xWrap: Int32 = 0, yWrap: Int32 = 0, zWrap: Int32 = 0
  ) -> Float {
    return stb_perlin_noise3_seed(x, y, z, xWrap, yWrap, zWrap, seed)
  }

  public static func noise(
    x: Float, y: Float, z: Float, xWrap: Int32 = 0, yWrap: Int32 = 0, zWrap: Int32 = 0
  ) -> Float {
    return stb_perlin_noise3(x, y, z, xWrap, yWrap, zWrap)
  }
}
