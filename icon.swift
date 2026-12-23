// Draws the app icon: swift icon.swift i.iconset && iconutil -c icns i.iconset -o AppIcon.icns
import AppKit
let out = URL(filePath: CommandLine.arguments[1]); try! FileManager.default.createDirectory(at: out, withIntermediateDirectories: true)
for (points, scale) in [(16, 1), (16, 2), (32, 1), (32, 2), (128, 1), (128, 2), (256, 1), (256, 2), (512, 1), (512, 2)] {
  let n = points * scale, s = CGFloat(n) / 1024
  let rep = NSBitmapImageRep(bitmapDataPlanes: nil, pixelsWide: n, pixelsHigh: n, bitsPerSample: 8, samplesPerPixel: 4, hasAlpha: true, isPlanar: false, colorSpaceName: .deviceRGB, bytesPerRow: 0, bitsPerPixel: 0)!
  NSGraphicsContext.current = NSGraphicsContext(bitmapImageRep: rep)
  NSAffineTransform(transform: AffineTransform(scale: s)).concat()
  let tile = NSBezierPath(roundedRect: NSRect(x: 100, y: 100, width: 824, height: 824), xRadius: 185, yRadius: 185)
  NSColor.white.setFill(); tile.fill(); tile.addClip()
  NSColor.black.setFill()
  // A treemap: black blocks on white.
  for (x, y, w, h) in [(230, 230, 270, 564), (532, 510, 262, 284), (532, 230, 140, 248), (704, 370, 90, 108), (704, 230, 90, 108)] {
    NSBezierPath(rect: NSRect(x: x, y: y, width: w, height: h)).fill()
  }
  try! rep.representation(using: .png, properties: [:])!.write(to: out.appending(path: "icon_\(points)x\(points)\(scale == 2 ? "@2x" : "").png"))
}
