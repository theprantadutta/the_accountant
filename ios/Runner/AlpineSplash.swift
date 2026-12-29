import Flutter
import UIKit

/// The animated splash, over the Flutter view until the app has something to
/// show.
///
/// iOS only allows a still launch screen, so this opens on the same flat sky
/// and mark and then moves: the mark climbs, the ranges rise under it at
/// different speeds, and the sun (or moon) follows. Everything is a Core
/// Animation layer, so it keeps moving while Flutter starts on the main thread.
///
/// The same picture as `AlpineRange` in alpine_scene.dart, with the same random
/// seed, so a long wait can hand over to the Flutter copy without a jump.
/// Change the two, and SplashScene.kt, together.
final class AlpineSplash: UIView {
  /// From the still launch screen to the finished picture.
  private static let entrance: CFTimeInterval = 1.15
  private static let exit: CFTimeInterval = 0.38
  /// Leaves by itself if Flutter never says it is ready.
  private static let longest: TimeInterval = 10

  private static let nightKey = "alpine_splash_night"
  private static let languageKey = "alpine_splash_language"

  private static weak var current: AlpineSplash?

  /// `splashTagline` in the ARB files.
  private static let taglines = [
    "en": "Money, brighter.",
    "am": "ገንዘብ፣ በብሩህ።",
    "bn": "টাকা, আরও উজ্জ্বল।",
    "de": "Geld, nur heller.",
    "fa": "پول، روشن‌تر.",
    "fr": "L'argent, plus clair.",
    "hi": "पैसा, और रौशन।",
    "ms": "Wang, lebih ceria.",
    "pt": "Dinheiro, mais claro.",
    "sw": "Pesa, kwa uwazi zaidi.",
    "ar": "أموالك أوضح.",
    "es": "Tu dinero, más claro.",
    "id": "Uang, lebih cerah.",
    "it": "I tuoi soldi, più chiari.",
    "th": "เรื่องเงิน สดใสขึ้น",
  ]

  private static let day: [UInt32] = [
    0xD5B5F4, 0xA797E6, 0xFFF4EB, 0xCBC7FF, 0x887CDA, 0x6559BA,
    0x493C92, 0x282359, 0xF6D3DD, 0x8684E6, 0xFFF8D5,
  ]
  private static let dark: [UInt32] = [
    0x9384DB, 0x514DA0, 0xD1CAFA, 0x797BD1, 0x3D438F, 0x272D68,
    0x141D48, 0x0A122D, 0x7776CC, 0x1F2967, 0xFFEFCE,
  ]

  // MARK: - Using it

  static func attach(to window: UIWindow) {
    guard current == nil else { return }
    let groundNight = window.traitCollection.userInterfaceStyle == .dark
    let splash = AlpineSplash(frame: window.bounds, groundNight: groundNight)
    splash.autoresizingMask = [.flexibleWidth, .flexibleHeight]
    window.addSubview(splash)
    current = splash
    DispatchQueue.main.asyncAfter(deadline: .now() + longest) { [weak splash] in
      splash?.leave {}
    }
  }

  static func register(with messenger: FlutterBinaryMessenger) {
    let channel = FlutterMethodChannel(
      name: "the_accountant/splash", binaryMessenger: messenger)
    channel.setMethodCallHandler { call, result in
      switch call.method {
      case "leave":
        guard let splash = current else { return result(nil) }
        splash.leave { result(nil) }
      case "remember":
        // The app's own mode and language, for the next launch.
        let arguments = call.arguments as? [String: Any]
        // No mode of its own means that the app follows the phone.
        if let night = arguments?["night"] as? Bool {
          UserDefaults.standard.set(night, forKey: nightKey)
        } else {
          UserDefaults.standard.removeObject(forKey: nightKey)
        }
        UserDefaults.standard.set(arguments?["language"] as? String ?? "en", forKey: languageKey)
        result(nil)
      default:
        result(FlutterMethodNotImplemented)
      }
    }
  }

  // MARK: - Building the picture

  private let night: Bool
  private let colors: [CGColor]
  private let still = UIAccessibility.isReduceMotionEnabled
  private let began = CACurrentMediaTime()
  private var built = false
  private var leaving = false
  private var onGone: [() -> Void] = []

  /// Each layer and how far it sinks on the way out.
  private var sinking: [(CALayer, CGFloat)] = []
  private let markLayer = CALayer()
  private let title = UILabel()
  private let tagline = UILabel()

  private init(frame: CGRect, groundNight: Bool) {
    let defaults = UserDefaults.standard
    night = defaults.object(forKey: Self.nightKey) == nil
      ? groundNight : defaults.bool(forKey: Self.nightKey)
    colors = (night ? Self.dark : Self.day).map { Self.rgb($0) }
    super.init(frame: frame)
    // The launch screen's own ground; see LaunchBackground in the assets.
    backgroundColor = UIColor(cgColor: Self.rgb(groundNight ? 0x242A5A : 0xF1E2FB))
    accessibilityElementsHidden = true
    clipsToBounds = true
    let saved = defaults.string(forKey: Self.languageKey)
    let language = saved ?? Locale.current.languageCode ?? "en"
    tagline.text = Self.taglines[language] ?? Self.taglines["en"]
    build()
  }

  @available(*, unavailable)
  required init?(coder: NSCoder) { fatalError("init(coder:) is not used") }

  private static func rgb(_ hex: UInt32, _ alpha: CGFloat = 1) -> CGColor {
    UIColor(
      red: CGFloat((hex >> 16) & 0xFF) / 255,
      green: CGFloat((hex >> 8) & 0xFF) / 255,
      blue: CGFloat(hex & 0xFF) / 255,
      alpha: alpha
    ).cgColor
  }

  private var seed: Int64 = 247
  private func rand() -> CGFloat {
    seed = seed * 16807 % 2_147_483_647
    return CGFloat(seed) / 2_147_483_647
  }

  private var sx: CGFloat { bounds.width / 358 }
  private var sy: CGFloat { bounds.height * 0.55 / 420 }

  private func build() {
    guard !built, bounds.width > 0, bounds.height > 0 else { return }
    built = true
    let w = bounds.width
    let h = bounds.height
    let rangeTop = h * 0.45
    let rangeFrame = CGRect(x: 0, y: rangeTop, width: w, height: h - rangeTop)

    let sky = CAGradientLayer()
    sky.frame = bounds
    sky.colors = (night ? [0x101736, 0x303571, 0x7262BF] : [0xD5D2FF, 0xF6E4FA, 0xFFD5C3])
      .map { Self.rgb($0) }
    sky.locations = [0, 0.52, 0.75]
    layer.addSublayer(sky)
    fade(sky, from: 0, over: 0.45)

    // Stars come first from the random run, as in the Dart painter.
    let stars = CALayer()
    if night {
      for i in 0..<48 {
        let x = (rand() * 358).rounded(.down)
        let y = (rand() * 90).rounded(.down)
        let r = (rand() > 0.8 ? 1.3 : 0.65) * sy
        let star = CALayer()
        star.frame = CGRect(x: x * sx - r, y: y * sy - r, width: 2 * r, height: 2 * r)
        star.cornerRadius = r
        star.backgroundColor = Self.rgb(0xFFFFFF, 0.72)
        stars.addSublayer(star)
        pulse(star, to: 0.4, over: 1.3 + Double(i % 7) * 0.22, offset: Double(i) * 0.17)
      }
      stars.frame = rangeFrame
      layer.addSublayer(stars)
      fade(stars, from: 0, over: 0.45)
    }

    let orb = makeOrb()
    orb.frame = rangeFrame
    layer.addSublayer(orb)
    rise(orb, from: 0.26, to: 1.12, travel: rangeFrame.height, leave: 40, fades: false)
    if !night { addBirds(in: rangeFrame) }

    let far = makeLayer(rangeFrame)
    poly(far, 0, [0, 91, 31, 78, 61, 90, 89, 71, 119, 92, 169, 82, 213, 114, 248, 88,
      265, 96, 311, 58, 358, 86, 358, 236, 0, 236])
    poly(far, 1, [0, 91, 56, 113, 94, 86, 111, 100, 155, 69, 170, 71, 197, 38, 216, 64,
      229, 68, 258, 104, 310, 84, 358, 103, 358, 233, 0, 233])
    poly(far, 2, [128, 89, 155, 69, 170, 71, 197, 38, 216, 64, 229, 68, 251, 96,
      218, 78, 220, 90, 202, 74, 201, 85, 190, 69, 160, 92, 163, 78])
    poly(far, 3, [197, 38, 216, 64, 229, 68, 251, 96, 220, 79, 220, 90, 203, 74,
      202, 85, 196, 63, 184, 69])
    // Solid to the foot, for while the nearer land is still rising.
    poly(far, 1, [0, 230, 358, 230, 358, 421, 0, 421])
    let height = rangeFrame.height
    rise(far, from: 0.04, to: 0.82, travel: height * 0.95, leave: 28, fades: false)

    let mid = makeLayer(rangeFrame)
    poly(mid, 4, [0, 97, 38, 120, 66, 116, 117, 148, 166, 124, 193, 125, 249, 104,
      263, 108, 316, 73, 358, 94, 358, 236, 0, 236])
    let valley = UIBezierPath()
    valley.move(to: at(0, 109))
    valley.addQuadCurve(to: at(118, 163), controlPoint: at(48, 114))
    valley.addLine(to: at(194, 193))
    valley.addQuadCurve(to: at(296, 134), controlPoint: at(235, 146))
    valley.addLine(to: at(358, 103))
    valley.addLine(to: at(358, 237))
    valley.addLine(to: at(0, 237))
    valley.close()
    shape(mid, 5, valley.cgPath)
    poly(mid, 6, [0, 136, 45, 151, 90, 180, 133, 191, 213, 225, 0, 225])
    poly(mid, 6, [358, 133, 325, 148, 297, 178, 240, 201, 211, 225, 358, 225])
    grove(mid, 6, 0, 139, 130, 28, 42, 59)
    grove(mid, 6, 358, 139, -117, 31, 34, 67)
    let lake = CAGradientLayer()
    lake.frame = CGRect(x: 0, y: 224 * sy, width: w, height: rangeFrame.height - 224 * sy)
    lake.colors = [colors[8], colors[9]]
    mid.addSublayer(lake)
    for i in 0..<92 {
      let step = CGFloat(i)
      let x = (256 + (rand() - 0.5) * (25 + step * 1.35)).rounded(.down)
      let width = 2 + (rand() * 24).rounded(.down)
      let glint = CALayer()
      glint.frame = CGRect(
        x: x * sx, y: (225 + step * 1.54) * sy, width: width * sx, height: 1.3 * sy)
      glint.cornerRadius = 0.6 * sy
      glint.backgroundColor = colors[10]
      glint.opacity = Float(0.16 + rand() * 0.5)
      mid.addSublayer(glint)
      pulse(glint, to: 0.5, over: 0.8 + Double(i % 5) * 0.14, offset: Double(i) * 0.21)
    }
    rise(mid, from: 0.09, to: 0.9, travel: height, leave: 48, fades: false)

    let shores = makeLayer(rangeFrame)
    poly(shores, 6, [0, 191, 117, 208, 183, 230, 0, 245])
    poly(shores, 6, [358, 183, 311, 198, 255, 219, 217, 228, 358, 239])
    grove(shores, 6, 0, 195, 128, 65, 34, 20)
    grove(shores, 6, 358, 196, -102, 62, 32, 25)
    poly(shores, 6, [0, 233, 54, 247, 105, 272, 155, 284, 0, 297])
    poly(shores, 6, [358, 239, 293, 255, 248, 267, 358, 277])
    grove(shores, 6, 0, 245, 113, 73, 39, 35)
    grove(shores, 6, 358, 241, -90, 51, 32, 26)
    rise(shores, from: 0.14, to: 0.98, travel: height * 1.05, leave: 72, fades: false)

    let front = makeLayer(rangeFrame)
    let ground = UIBezierPath()
    ground.move(to: at(0, 271))
    ground.addQuadCurve(to: at(114, 371), controlPoint: at(83, 319))
    for (x, y) in [(190, 408), (259, 368), (358, 313), (358, 421), (0, 421)] {
      ground.addLine(to: at(CGFloat(x), CGFloat(y)))
    }
    ground.close()
    shape(front, 7, ground.cgPath)
    grove(front, 7, 0, 302, 168, 155, 42, 113)
    grove(front, 7, 358, 334, -125, 125, 36, 60)
    rise(front, from: 0.19, to: 1.06, travel: height * 1.1, leave: 114, fades: false)

    addWords()
    addMark()
  }

  private func at(_ x: CGFloat, _ y: CGFloat) -> CGPoint { CGPoint(x: x * sx, y: y * sy) }

  private func makeLayer(_ frame: CGRect) -> CALayer {
    let made = CALayer()
    made.frame = frame
    layer.addSublayer(made)
    return made
  }

  private func shape(_ parent: CALayer, _ color: Int, _ path: CGPath) {
    let made = CAShapeLayer()
    made.path = path
    made.fillColor = colors[color]
    parent.addSublayer(made)
  }

  private func poly(_ parent: CALayer, _ color: Int, _ points: [CGFloat]) {
    let path = CGMutablePath()
    path.move(to: at(points[0], points[1]))
    for i in stride(from: 2, to: points.count - 1, by: 2) {
      path.addLine(to: at(points[i], points[i + 1]))
    }
    path.closeSubpath()
    shape(parent, color, path)
  }

  private static let fir: CGPath = {
    let points: [CGFloat] = [
      0, -100, -7, -75, -4, -77, -12, -57, -7, -59, -17, -39, -11, -42, -22, -19, -15, -23,
      -27, -2, -3, -6, -3, 8, 3, 8, 3, -6, 27, -2, 15, -23, 22, -19, 11, -42, 17, -39, 7, -59,
      12, -57, 4, -77, 7, -75,
    ]
    let path = CGMutablePath()
    path.move(to: CGPoint(x: points[0], y: points[1]))
    for i in stride(from: 2, to: points.count - 1, by: 2) {
      path.addLine(to: CGPoint(x: points[i], y: points[i + 1]))
    }
    path.closeSubpath()
    return path
  }()

  /// A row of firs as one path, so a whole wood is a single layer.
  private func grove(
    _ parent: CALayer, _ color: Int, _ x: CGFloat, _ y: CGFloat, _ width: CGFloat,
    _ height: CGFloat, _ count: Int, _ drop: CGFloat
  ) {
    let path = CGMutablePath()
    for i in 0..<count {
      let f = CGFloat(i) / CGFloat(count)
      let scale = height * (0.31 + 0.75 * rand()) * (1 - f * 0.68) / 100 * sy
      let place = CGAffineTransform(
        a: scale, b: 0, c: 0, d: scale, tx: (x + width * f) * sx, ty: (y + drop * f) * sy)
      path.addPath(Self.fir, transform: place)
    }
    shape(parent, color, path)
  }

  private func makeOrb() -> CALayer {
    let holder = CALayer()
    let centre = at(262, 59)
    func disc(_ radius: CGFloat, _ alpha: Float) -> CAShapeLayer {
      let r = radius * sy
      let made = CAShapeLayer()
      made.bounds = CGRect(x: 0, y: 0, width: 2 * r, height: 2 * r)
      made.position = centre
      made.path = CGPath(ellipseIn: made.bounds, transform: nil)
      made.fillColor = colors[10]
      made.opacity = alpha
      holder.addSublayer(made)
      return made
    }
    for halo in [disc(54, 0.1), disc(41, 0.17)] where !still {
      // The halo breathes, slowly.
      let breath = CABasicAnimation(keyPath: "transform.scale")
      breath.fromValue = 1
      breath.toValue = 1.05
      breath.duration = 2.8
      breath.autoreverses = true
      breath.repeatCount = .infinity
      breath.timingFunction = CAMediaTimingFunction(name: .easeInEaseOut)
      halo.add(breath, forKey: "breath")
    }
    if night {
      let moon = CAShapeLayer()
      moon.path = Self.crescent(at: centre, scale: sy)
      moon.fillColor = colors[10]
      holder.addSublayer(moon)
    } else {
      _ = disc(31, 1)
    }
    return holder
  }

  /// A disc with another taken out of it, tips at (7,-30) and (29,10).
  private static func crescent(at centre: CGPoint, scale: CGFloat) -> CGPath {
    let a = CGPoint(x: 7, y: -30)
    let b = CGPoint(x: 29, y: 10)
    let mid = CGPoint(x: (a.x + b.x) / 2, y: (a.y + b.y) / 2)
    let length = hypot(b.x - a.x, b.y - a.y)
    // Unit normal pointing at the lit side, down and to the left.
    let normal = CGPoint(x: -(b.y - a.y) / length, y: (b.x - a.x) / length)
    func middle(_ radius: CGFloat, _ side: CGFloat) -> CGPoint {
      let off = max(0, radius * radius - length * length / 4).squareRoot() * side
      return CGPoint(x: mid.x + normal.x * off, y: mid.y + normal.y * off)
    }
    func angle(_ p: CGPoint, _ c: CGPoint) -> CGFloat { atan2(p.y - c.y, p.x - c.x) }
    let outer = middle(31, 1)
    let inner = middle(29, -1)
    let path = CGMutablePath()
    var place = CGAffineTransform(translationX: centre.x, y: centre.y)
      .scaledBy(x: scale, y: scale)
    // `clockwise` is in Core Graphics' y-up sense, so it reads backwards here.
    path.addArc(
      center: outer, radius: 31, startAngle: angle(a, outer), endAngle: angle(b, outer),
      clockwise: true)
    path.addArc(
      center: inner, radius: 29, startAngle: angle(b, inner), endAngle: angle(a, inner),
      clockwise: false)
    path.closeSubpath()
    return path.copy(using: &place) ?? path
  }

  private func addBirds(in frame: CGRect) {
    let path = CGMutablePath()
    var pen = CGPoint(x: 45, y: 61)
    path.move(to: at(pen.x, pen.y))
    func curve(_ cx: CGFloat, _ cy: CGFloat, _ x: CGFloat, _ y: CGFloat) {
      path.addQuadCurve(
        to: at(pen.x + x, pen.y + y), control: at(pen.x + cx, pen.y + cy))
      pen = CGPoint(x: pen.x + x, y: pen.y + y)
    }
    func hop(_ x: CGFloat, _ y: CGFloat) {
      pen = CGPoint(x: pen.x + x, y: pen.y + y)
      path.move(to: at(pen.x, pen.y))
    }
    curve(7, -3, 11, 3)
    curve(4, -7, 12, -6)
    hop(14, -16)
    curve(6, -2, 9, 3)
    curve(3, -6, 9, -5)
    hop(7, 20)
    curve(4, -1, 6, 2)
    curve(2, -4, 6, -3)

    let birds = CAShapeLayer()
    birds.frame = frame
    birds.path = path
    birds.fillColor = nil
    birds.strokeColor = Self.rgb(0x64529C)
    birds.lineWidth = 1.6 * sy
    birds.lineCap = .round
    layer.addSublayer(birds)
    fade(birds, from: 0.32, over: 0.5)
    guard !still else { return }
    // They glide in and keep drifting.
    let glide = CABasicAnimation(keyPath: "transform.translation.x")
    glide.fromValue = -26
    glide.toValue = 0
    glide.duration = 0.9
    glide.beginTime = began + 0.32
    glide.fillMode = .backwards
    glide.timingFunction = Self.riseEase
    birds.add(glide, forKey: "glide")
    let drift = CABasicAnimation(keyPath: "transform.translation.x")
    drift.byValue = 14
    drift.duration = 10
    drift.isAdditive = true
    birds.add(drift, forKey: "drift")
  }

  private func addWords() {
    func font(_ name: String, _ size: CGFloat, _ weight: UIFont.Weight) -> UIFont {
      let key = FlutterDartProject.lookupKey(forAsset: "assets/fonts/\(name).ttf")
      if let path = Bundle.main.path(forResource: key, ofType: nil),
        let data = NSData(contentsOfFile: path),
        let provider = CGDataProvider(data: data),
        let face = CGFont(provider)
      {
        return CTFontCreateWithGraphicsFont(face, size, nil, nil) as UIFont
      }
      return .systemFont(ofSize: size, weight: weight)
    }
    let top = markTop + 92 + 20
    title.attributedText = NSAttributedString(
      string: "The Accountant",
      attributes: [
        .font: font("DMSans-Bold", 32, .bold), .kern: -1.2,
        .foregroundColor: UIColor(cgColor: Self.rgb(night ? 0xFFFFFF : 0x25213F)),
      ])
    title.textAlignment = .center
    title.adjustsFontSizeToFitWidth = true
    title.frame = CGRect(x: 24, y: top, width: bounds.width - 48, height: 42)
    tagline.font = font("DMSans-Medium", 16, .medium)
    tagline.textColor = UIColor(cgColor: Self.rgb(night ? 0xDDDFFF : 0x5B5480))
    tagline.textAlignment = .center
    tagline.frame = CGRect(x: 24, y: top + 44, width: bounds.width - 48, height: 26)
    for (label, start) in [(title, 0.56), (tagline, 0.65)] {
      addSubview(label)
      fade(label.layer, from: start, over: 0.34)
      if !still { slide(label.layer, from: start, over: 0.34, travel: 10, ease: Self.easeOut) }
    }
  }

  private var markTop: CGFloat {
    bounds.height * (bounds.height < 640 ? 0.07 : 0.19)
  }

  private func addMark() {
    markLayer.frame = CGRect(x: (bounds.width - 92) / 2, y: markTop, width: 92, height: 92)
    let tile = CAGradientLayer()
    tile.frame = markLayer.bounds
    tile.colors = [Self.rgb(0xA88CFF), Self.rgb(0x5131C3)]
    tile.startPoint = .zero
    tile.endPoint = CGPoint(x: 0.49, y: 0.98)
    let outline = UIBezierPath(
      roundedRect: CGRect(x: 1, y: 1, width: 90, height: 90), cornerRadius: 27)
    let mask = CAShapeLayer()
    mask.path = outline.cgPath
    tile.mask = mask
    markLayer.addSublayer(tile)

    func stroke(_ path: UIBezierPath, _ color: CGColor, _ width: CGFloat, _ cap: CAShapeLayerLineCap)
    {
      let made = CAShapeLayer()
      made.path = path.cgPath
      made.fillColor = nil
      made.strokeColor = color
      made.lineWidth = width
      made.lineCap = cap
      made.lineJoin = .round
      markLayer.addSublayer(made)
    }
    stroke(outline, Self.rgb(0xFFFFFF, 0.4), 1, .butt)
    func p(_ x: CGFloat, _ y: CGFloat) -> CGPoint { CGPoint(x: x, y: y) }
    let roof = UIBezierPath()
    roof.move(to: p(20, 43))
    roof.addLine(to: p(42, 21))
    roof.addQuadCurve(to: p(48, 22), controlPoint: p(45, 18))
    roof.addLine(to: p(62, 39))
    stroke(roof, Self.rgb(0xDED2FF), 6, .butt)
    let wallet = UIBezierPath()
    wallet.move(to: p(68, 45))
    wallet.addLine(to: p(68, 43))
    wallet.addQuadCurve(to: p(62, 38), controlPoint: p(68, 38))
    wallet.addLine(to: p(27, 38))
    wallet.addQuadCurve(to: p(20, 45), controlPoint: p(20, 38))
    wallet.addLine(to: p(20, 63))
    wallet.addQuadCurve(to: p(27, 70), controlPoint: p(20, 70))
    wallet.addLine(to: p(62, 70))
    wallet.addQuadCurve(to: p(68, 64), controlPoint: p(68, 70))
    wallet.addLine(to: p(68, 60))
    stroke(wallet, Self.rgb(0xFFFFFF), 6, .round)
    for (path, color) in [
      (UIBezierPath(roundedRect: CGRect(x: 50, y: 46, width: 24, height: 16), cornerRadius: 8),
        Self.rgb(0xFFFFFF)),
      (UIBezierPath(ovalIn: CGRect(x: 55, y: 51, width: 6, height: 6)), Self.rgb(0x714DDA)),
    ] {
      let made = CAShapeLayer()
      made.path = path.cgPath
      made.fillColor = color
      markLayer.addSublayer(made)
    }

    layer.addSublayer(markLayer)
    guard !still else { return }
    // It leads: from the launch screen's centre up to its place.
    slide(
      markLayer, from: 0, over: 0.7, travel: (bounds.height - 92) / 2 - markTop,
      ease: CAMediaTimingFunction(controlPoints: 0.3, 0, 0.1, 1))
  }

  // MARK: - Moving it

  private static let riseEase = CAMediaTimingFunction(controlPoints: 0.22, 0.8, 0.24, 1)
  private static let easeOut = CAMediaTimingFunction(controlPoints: 0, 0, 0.2, 1)

  private func slide(
    _ target: CALayer, from start: CFTimeInterval, over length: CFTimeInterval,
    travel: CGFloat, ease: CAMediaTimingFunction
  ) {
    let move = CABasicAnimation(keyPath: "transform.translation.y")
    move.fromValue = travel
    move.toValue = 0
    move.beginTime = began + start
    move.duration = length
    move.fillMode = .backwards
    move.timingFunction = ease
    target.add(move, forKey: "slide")
  }

  private func fade(_ target: CALayer, from start: CFTimeInterval, over length: CFTimeInterval) {
    let appear = CABasicAnimation(keyPath: "opacity")
    appear.fromValue = 0
    appear.toValue = target.opacity
    appear.beginTime = began + (still ? 0 : start)
    appear.duration = length
    appear.fillMode = .backwards
    appear.timingFunction = Self.easeOut
    target.add(appear, forKey: "appear")
  }

  /// Brings a layer up into place, and remembers how far it sinks on leaving.
  private func rise(
    _ target: CALayer, from start: CFTimeInterval, to end: CFTimeInterval, travel: CGFloat,
    leave: CGFloat, fades: Bool = true
  ) {
    sinking.append((target, leave))
    if fades || still { fade(target, from: start, over: 0.26) }
    if !still {
      slide(target, from: start, over: end - start, travel: travel, ease: Self.riseEase)
    }
  }

  private func pulse(
    _ target: CALayer, to low: Float, over length: CFTimeInterval, offset: CFTimeInterval
  ) {
    guard !still else { return }
    let dim = CABasicAnimation(keyPath: "opacity")
    dim.fromValue = target.opacity
    dim.toValue = target.opacity * low
    dim.duration = length
    dim.timeOffset = offset
    dim.autoreverses = true
    dim.repeatCount = .infinity
    dim.timingFunction = CAMediaTimingFunction(name: .easeInEaseOut)
    target.add(dim, forKey: "pulse")
  }

  /// Uncovers the app once the entrance has finished, then calls `then`.
  private func leave(_ then: @escaping () -> Void) {
    guard superview != nil else { return then() }
    onGone.append(then)
    guard !leaving else { return }
    leaving = true
    let left = max(0, began + (still ? 0.3 : Self.entrance) - CACurrentMediaTime())
    DispatchQueue.main.asyncAfter(deadline: .now() + left) { [self] in
      if !still {
        for (target, distance) in sinking + [(markLayer, -14), (title.layer, -14), (tagline.layer, -14)] {
          let sink = CABasicAnimation(keyPath: "transform.translation.y")
          sink.toValue = distance
          sink.duration = Self.exit
          sink.fillMode = .forwards
          sink.isRemovedOnCompletion = false
          sink.timingFunction = CAMediaTimingFunction(name: .easeIn)
          target.add(sink, forKey: "sink")
        }
      }
      UIView.animate(
        withDuration: Self.exit, delay: 0, options: .curveEaseOut,
        animations: { self.alpha = 0 },
        completion: { _ in
          self.removeFromSuperview()
          let waiting = self.onGone
          self.onGone = []
          waiting.forEach { $0() }
        })
    }
  }
}
