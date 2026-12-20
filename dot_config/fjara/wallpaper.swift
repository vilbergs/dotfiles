// Fjara wallpaper: the black-sand shore seen from above.
// A ground of basalt-950, a field of basalt column tops (flat-topped hexagons in
// basalt-950..900, hairline gaps of ground between them) rising from the bottom with
// an uneven edge, and one tide line of surf across the width where the field begins.
// Flat colours only: no gradients, no glow. Deterministic, so it renders the same every time.
//
//   swift ~/.config/fjara/wallpaper.swift <width> <height> <out.png>
import CoreGraphics
import ImageIO
import UniformTypeIdentifiers
import Foundation

let W = Int(CommandLine.arguments[1])!, H = Int(CommandLine.arguments[2])!
let out = URL(fileURLWithPath: CommandLine.arguments[3])

func rgb(_ hex: UInt32, _ a: CGFloat = 1) -> CGColor {
  CGColor(srgbRed: CGFloat((hex >> 16) & 0xff) / 255, green: CGFloat((hex >> 8) & 0xff) / 255,
          blue: CGFloat(hex & 0xff) / 255, alpha: a)
}
// basalt scale
let b950 = 0x131516, b900 = 0x1e2122, b500 = 0x7f8382
let ground = rgb(UInt32(b950))

// Lerp between two hexes
func mix(_ a: Int, _ b: Int, _ t: CGFloat) -> CGColor {
  func c(_ s: Int) -> CGFloat { CGFloat(s & 0xff) / 255 }
  let r = c(a >> 16) + (c(b >> 16) - c(a >> 16)) * t
  let g = c(a >> 8) + (c(b >> 8) - c(a >> 8)) * t
  let bl = c(a) + (c(b) - c(a)) * t
  return CGColor(srgbRed: r, green: g, blue: bl, alpha: 1)
}

// Seeded PRNG (xorshift) so the shore is the same every render.
var seed: UInt64 = 0x46_6a_61_72_61 // "Fjara"
func rnd() -> CGFloat { seed ^= seed << 13; seed ^= seed >> 7; seed ^= seed << 17; return CGFloat(seed % 10_000) / 10_000 }

let cs = CGColorSpace(name: CGColorSpace.sRGB)!
let ctx = CGContext(data: nil, width: W, height: H, bitsPerComponent: 8, bytesPerRow: 0, space: cs,
                    bitmapInfo: CGImageAlphaInfo.premultipliedLast.rawValue)!
ctx.setFillColor(ground); ctx.fill(CGRect(x: 0, y: 0, width: W, height: H))

// Hex grid, flat-topped. r = circumradius. Gap between cells is ground showing through.
let r: CGFloat = CGFloat(W) / 54          // ~67 px on a 3600 px canvas
let gap: CGFloat = max(2, r * 0.07)
let dx = r * 1.5, dy = r * sqrt(3)
let tideY = CGFloat(H) * 0.36              // the water's edge, measured from the bottom (CG origin)

func hexPath(cx: CGFloat, cy: CGFloat, rad: CGFloat) -> CGPath {
  let p = CGMutablePath()
  for i in 0..<6 {
    let a = CGFloat(i) * .pi / 3
    let pt = CGPoint(x: cx + rad * cos(a), y: cy + rad * sin(a))
    i == 0 ? p.move(to: pt) : p.addLine(to: pt)
  }
  p.closeSubpath(); return p
}

// The field's upper edge wanders a little, column by column, and stays under the water line.
var col = 0
var cx: CGFloat = -r
while cx < CGFloat(W) + r {
  let edge = tideY - r * (0.6 + 1.6 * rnd())        // where this column of cells stops
  var cy: CGFloat = (col % 2 == 0) ? 0 : dy / 2
  while cy < edge {
    let dist = (tideY - cy) / tideY                   // 0 at the tide line, 1 at the bottom
    // Tones: mostly near-ground, lighter toward the water where the tops are wet.
    let t = 0.15 + 0.55 * rnd() * (1 - dist * 0.6)
    ctx.setFillColor(mix(b950, b900, t))
    ctx.addPath(hexPath(cx: cx, cy: cy, rad: r - gap / 2)); ctx.fillPath()
    cy += dy
  }
  cx += dx; col += 1
}

// The tide line: one line of surf, hairline weight, across the whole shore.
ctx.setFillColor(rgb(UInt32(b500)))
ctx.fill(CGRect(x: 0, y: tideY, width: CGFloat(W), height: 2))

let img = ctx.makeImage()!
let dest = CGImageDestinationCreateWithURL(out as CFURL, UTType.png.identifier as CFString, 1, nil)!
CGImageDestinationAddImage(dest, img, nil)
CGImageDestinationFinalize(dest)
print("wrote \(out.path) \(W)x\(H)")
