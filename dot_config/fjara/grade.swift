// Grade a photo into Fjara (Ryð side): desaturate, pull the shadows to a warm black
// beside basalt-950, bend the midtones toward moss and burnt iron, lift the highlights
// toward oxide-washed paper, darken the top quarter so the menu bar sits on near-black,
// crop to the screen's aspect, write PNG.
//   swift grade.swift in.jpg out.png W H [anchorY 0..1, where 0.5 centres the crop] [topDarken 0..1, default 0.85]
import CoreImage
import CoreImage.CIFilterBuiltins
import ImageIO
import UniformTypeIdentifiers
import Foundation

let a = CommandLine.arguments
let inURL = URL(fileURLWithPath: a[1]), outURL = URL(fileURLWithPath: a[2])
let W = CGFloat(Double(a[3])!), H = CGFloat(Double(a[4])!)
let anchor = a.count > 5 ? CGFloat(Double(a[5])!) : 0.5
let topDarken = a.count > 6 ? CGFloat(Double(a[6])!) : 0.85

var img = CIImage(contentsOf: inURL)!
// 1. Crop to aspect
let s = img.extent.size
let target = W / H
var cw = s.width, ch = s.height
if s.width / s.height > target { cw = s.height * target } else { ch = s.width / target }
let cx = (s.width - cw) / 2, cy = (s.height - ch) * anchor
img = img.cropped(to: CGRect(x: cx, y: cy, width: cw, height: ch))
// 2. Scale to W x H
let sc = W / cw
img = img.transformed(by: CGAffineTransform(scaleX: sc, y: sc))
img = img.cropped(to: CGRect(x: img.extent.minX, y: img.extent.minY, width: W, height: H))
// 3. Desaturate, a touch more contrast, darker
let cc = CIFilter.colorControls(); cc.inputImage = img; cc.saturation = 0.0; cc.contrast = 1.08; cc.brightness = -0.02
img = cc.outputImage!
let ex = CIFilter.exposureAdjust(); ex.inputImage = img; ex.ev = -0.45
img = ex.outputImage!
// 4. Tint, toward Ryð: shadows a warm black (just off basalt-950), midtones bent
//    toward moss and burnt iron (red over green over blue), highlights toward the
//    oxide-washed paper of the Ryð palette. Per channel: out = lo + (hi-lo)*t + k*t*(1-t),
//    where k pushes the midtones.
let poly = CIFilter.colorPolynomial(); poly.inputImage = img
func curve(_ lo: CGFloat, _ hi: CGFloat, mid k: CGFloat) -> CIVector { CIVector(x: lo, y: hi - lo + k, z: -k, w: 0) }
poly.redCoefficients   = curve(0x18/255.0, 0xee/255.0, mid:  0.11)
poly.greenCoefficients = curve(0x15/255.0, 0xdf/255.0, mid:  0.07)
poly.blueCoefficients  = curve(0x11/255.0, 0xc9/255.0, mid: -0.08)
img = poly.outputImage!
// 5. Top gradient: basalt-950 at `topDarken` alpha along the top edge, fading to nothing
//    by 42% down. The menu bar and anything near it sit on black sand.
let grad = CIFilter.linearGradient()
grad.point0 = CGPoint(x: 0, y: img.extent.maxY)
grad.point1 = CGPoint(x: 0, y: img.extent.maxY - H * 0.42)
grad.color0 = CIColor(red: 0x16/255.0, green: 0x13/255.0, blue: 0x10/255.0, alpha: topDarken)
grad.color1 = CIColor(red: 0x16/255.0, green: 0x13/255.0, blue: 0x10/255.0, alpha: 0)
let over = CIFilter.sourceOverCompositing()
over.inputImage = grad.outputImage!.cropped(to: img.extent); over.backgroundImage = img
img = over.outputImage!

let ctx = CIContext(options: [.workingColorSpace: CGColorSpace(name: CGColorSpace.sRGB)!])
let cg = ctx.createCGImage(img, from: CGRect(x: img.extent.minX, y: img.extent.minY, width: W, height: H), format: .RGBA8, colorSpace: CGColorSpace(name: CGColorSpace.sRGB)!)!
let dest = CGImageDestinationCreateWithURL(outURL as CFURL, UTType.png.identifier as CFString, 1, nil)!
CGImageDestinationAddImage(dest, cg, nil); CGImageDestinationFinalize(dest)
print("wrote", outURL.path, Int(W), "x", Int(H))
