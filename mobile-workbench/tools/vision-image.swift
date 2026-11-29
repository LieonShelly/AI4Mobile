// vision-image — 本机 macOS Vision 框架图像识别 CLI（零模型调用）
//
// 子命令：
//   ocr <img...>        文字识别（VNRecognizeTextRequest，含逐行框与置信度）
//   classify <img...>   图像分类（VNClassifyImageRequest）
//   faces <img...>      人脸检测（VNDetectFaceRectanglesRequest）
//   bodies <img...>     人体检测（VNDetectHumanRectanglesRequest）
//   barcodes <img...>   条码/二维码（VNDetectBarcodesRequest）
//   salient <img...>    显著区域（VNGenerateAttentionBasedSaliencyImageRequest）
//   all <img...>        以上全部
//
// 通用参数：
//   --json              机器可读输出
//   --fast              OCR 用 fast 级别（默认为 accurate）
//   --lang zh-Hans,en   OCR 指定语言（默认自动检测）
//   --top N             classify 输出条数（默认 10）
//   --min-conf X        过滤低于 X 的结果（默认 0）
//   --no-correct        OCR 关闭语言纠错
//
// 坐标系：Vision 原始 bbox 为归一化、左下原点；输出 x/y/w/h 为像素、左上原点（便于对截图定位），
//         norm 为原始归一化值。

import AppKit
import CoreGraphics
import Foundation
import ImageIO
import Vision

// MARK: - CLI 参数

struct Options {
    var command = ""
    var images: [String] = []
    var json = false
    var fast = false
    var languages: [String]? = nil
    var top = 10
    var minConfidence: Double = 0
    var languageCorrection = true
}

func usage() -> String {
    """
    usage: vision-image <ocr|classify|faces|bodies|barcodes|salient|all> <image>... [options]

    options:
      --json            JSON 输出
      --fast            OCR fast 级别（默认 accurate）
      --lang a,b        OCR 语言，如 zh-Hans,en-US（默认自动检测）
      --top N           分类输出条数（默认 10）
      --min-conf X      过滤低置信度结果（默认 0）
      --no-correct      OCR 关闭语言纠错
    """
}

func parseArgs() -> Options? {
    var o = Options()
    var rest: [String] = []
    var i = 1
    let argv = CommandLine.arguments
    while i < argv.count {
        let a = argv[i]
        switch a {
        case "--json": o.json = true
        case "--fast": o.fast = true
        case "--no-correct": o.languageCorrection = false
        case "--lang":
            i += 1
            guard i < argv.count else { return nil }
            o.languages = argv[i].split(separator: ",").map { $0.trimmingCharacters(in: .whitespaces) }
        case "--top":
            i += 1
            guard i < argv.count, let n = Int(argv[i]) else { return nil }
            o.top = n
        case "--min-conf":
            i += 1
            guard i < argv.count, let v = Double(argv[i]) else { return nil }
            o.minConfidence = v
        case "-h", "--help":
            print(usage())
            exit(0)
        default:
            rest.append(a)
        }
        i += 1
    }
    guard let cmd = rest.first else { return nil }
    o.command = cmd
    o.images = Array(rest.dropFirst())
    return o.images.isEmpty ? nil : o
}

// MARK: - 数据模型

struct Box: Codable {
    var x: Double, y: Double, w: Double, h: Double
    var norm: [Double]

    init(_ r: CGRect, imageWidth: CGFloat, imageHeight: CGFloat) {
        x = (r.minX * imageWidth).roundedTo(2)
        y = ((1 - r.maxY) * imageHeight).roundedTo(2)
        w = (r.width * imageWidth).roundedTo(2)
        h = (r.height * imageHeight).roundedTo(2)
        norm = [r.minX, r.minY, r.width, r.height].map { $0.roundedTo(4) }
    }
}

struct TextItem: Codable {
    var text: String
    var confidence: Double
    var box: Box
}

struct ClassItem: Codable { var label: String; var confidence: Double }
struct FaceItem: Codable { var confidence: Double; var box: Box }
struct BarcodeItem: Codable { var payload: String; var symbology: String; var confidence: Double; var box: Box }
struct RegionItem: Codable { var confidence: Double; var box: Box }

struct ImageResult: Codable {
    var image: String
    var width: Int
    var height: Int
    var error: String?
    var ocr: [TextItem]?
    var ocrFullText: String?
    var classify: [ClassItem]?
    var faces: [FaceItem]?
    var bodies: [FaceItem]?
    var barcodes: [BarcodeItem]?
    var salient: [RegionItem]?
}

extension Double {
    func roundedTo(_ places: Int) -> Double {
        let m = pow(10.0, Double(places))
        return (self * m).rounded() / m
    }
}

extension CGFloat {
    func roundedTo(_ places: Int) -> Double { Double(self).roundedTo(places) }
}

func loadImage(_ path: String) -> (CGImage, Int, Int)? {
    let url = URL(fileURLWithPath: path)
    guard let src = CGImageSourceCreateWithURL(url as CFURL, nil),
          let cg = CGImageSourceCreateImageAtIndex(src, 0, nil)
    else { return nil }
    return (cg, cg.width, cg.height)
}

// 阅读顺序：先上后下、同行先左后右（按像素左上原点）
func readingOrder(_ a: Box, _ b: Box, lineTolerance: Double) -> Bool {
    if abs(a.y - b.y) > lineTolerance { return a.y < b.y }
    return a.x < b.x
}

// MARK: - 各能力

func runOCR(_ cg: CGImage, _ o: Options) throws -> (items: [TextItem], fullText: String) {
    let req = VNRecognizeTextRequest()
    req.recognitionLevel = o.fast ? .fast : .accurate
    req.usesLanguageCorrection = o.languageCorrection
    if let langs = o.languages {
        req.recognitionLanguages = langs
        req.automaticallyDetectsLanguage = false
    } else {
        req.automaticallyDetectsLanguage = true
    }
    try VNImageRequestHandler(cgImage: cg, options: [:]).perform([req])

    let w = CGFloat(cg.width), h = CGFloat(cg.height)
    var items: [TextItem] = []
    for obs in (req.results ?? []) {
        guard let cand = obs.topCandidates(1).first else { continue }
        if Double(cand.confidence) < o.minConfidence { continue }
        items.append(TextItem(text: cand.string,
                              confidence: Double(cand.confidence).roundedTo(3),
                              box: Box(obs.boundingBox, imageWidth: w, imageHeight: h)))
    }
    let tol = Double(h) * 0.012
    items.sort { readingOrder($0.box, $1.box, lineTolerance: tol) }
    let full = items.map(\.text).joined(separator: "\n")
    return (items, full)
}

func runClassify(_ cg: CGImage, _ o: Options) throws -> [ClassItem] {
    let req = VNClassifyImageRequest()
    try VNImageRequestHandler(cgImage: cg, options: [:]).perform([req])
    let list = (req.results ?? [])
        .map { ClassItem(label: $0.identifier, confidence: Double($0.confidence).roundedTo(3)) }
        .filter { $0.confidence >= max(o.minConfidence, 0.01) }
        .sorted { $0.confidence > $1.confidence }
    return Array(list.prefix(o.top))
}

func runFaces(_ cg: CGImage, _ o: Options) throws -> [FaceItem] {
    let req = VNDetectFaceRectanglesRequest()
    try VNImageRequestHandler(cgImage: cg, options: [:]).perform([req])
    let w = CGFloat(cg.width), h = CGFloat(cg.height)
    return (req.results ?? []).map {
        FaceItem(confidence: Double($0.confidence).roundedTo(3),
                 box: Box($0.boundingBox, imageWidth: w, imageHeight: h))
    }
}

func runBodies(_ cg: CGImage, _ o: Options) throws -> [FaceItem] {
    let req = VNDetectHumanRectanglesRequest()
    req.upperBodyOnly = false
    try VNImageRequestHandler(cgImage: cg, options: [:]).perform([req])
    let w = CGFloat(cg.width), h = CGFloat(cg.height)
    return (req.results ?? []).map {
        FaceItem(confidence: Double($0.confidence).roundedTo(3),
                 box: Box($0.boundingBox, imageWidth: w, imageHeight: h))
    }
}

func runBarcodes(_ cg: CGImage, _ o: Options) throws -> [BarcodeItem] {
    let req = VNDetectBarcodesRequest()
    try VNImageRequestHandler(cgImage: cg, options: [:]).perform([req])
    let w = CGFloat(cg.width), h = CGFloat(cg.height)
    return (req.results ?? []).map {
        BarcodeItem(payload: $0.payloadStringValue ?? "",
                    symbology: $0.symbology.rawValue,
                    confidence: Double($0.confidence).roundedTo(3),
                    box: Box($0.boundingBox, imageWidth: w, imageHeight: h))
    }
}

func runSalient(_ cg: CGImage, _ o: Options) throws -> [RegionItem] {
    let req = VNGenerateAttentionBasedSaliencyImageRequest()
    try VNImageRequestHandler(cgImage: cg, options: [:]).perform([req])
    let w = CGFloat(cg.width), h = CGFloat(cg.height)
    return (req.results?.first?.salientObjects ?? []).map {
        RegionItem(confidence: Double($0.confidence).roundedTo(3),
                   box: Box($0.boundingBox, imageWidth: w, imageHeight: h))
    }
}

// MARK: - 输出

func printText(_ s: String) { print(s) }

func render(_ r: ImageResult, _ o: Options) {
    if o.json { return }  // JSON 在调用方统一编码
    print("## \(r.image)  [\(r.width)x\(r.height)]")
    if let e = r.error { print("error: \(e)"); return }
    if let items = r.ocr {
        print("OCR (\(items.count) 行):")
        if items.isEmpty { print("  <无文字>") }
        for it in items {
            print(String(format: "  [%.2f @ %d,%d %dx%d] %@",
                         it.confidence, Int(it.box.x), Int(it.box.y),
                         Int(it.box.w), Int(it.box.h), it.text))
        }
    }
    if let c = r.classify {
        print("CLASSIFY (\(c.count)):")
        for it in c { print(String(format: "  %@ %.3f", it.label, it.confidence)) }
    }
    if let f = r.faces {
        print("FACES: \(f.count)")
        for it in f { print(String(format: "  [%.2f @ %d,%d %dx%d]", it.confidence, Int(it.box.x), Int(it.box.y), Int(it.box.w), Int(it.box.h))) }
    }
    if let b = r.bodies {
        print("BODIES: \(b.count)")
        for it in b { print(String(format: "  [%.2f @ %d,%d %dx%d]", it.confidence, Int(it.box.x), Int(it.box.y), Int(it.box.w), Int(it.box.h))) }
    }
    if let b = r.barcodes {
        print("BARCODES: \(b.count)")
        for it in b { print("  \(it.symbology) \(it.payload)") }
    }
    if let s = r.salient {
        print("SALIENT: \(s.count)")
        for it in s { print(String(format: "  [%.2f @ %d,%d %dx%d]", it.confidence, Int(it.box.x), Int(it.box.y), Int(it.box.w), Int(it.box.h))) }
    }
    print("")
}

// MARK: - main

guard let opts = parseArgs() else {
    FileHandle.standardError.write((usage() + "\n").data(using: .utf8)!)
    exit(2)
}

let validCommands: Set<String> = ["ocr", "classify", "faces", "bodies", "barcodes", "salient", "all"]
guard validCommands.contains(opts.command) else {
    FileHandle.standardError.write(("unknown command: \(opts.command)\n" + usage() + "\n").data(using: .utf8)!)
    exit(2)
}

var results: [ImageResult] = []
var hadFailure = false

for path in opts.images {
    guard let (cg, w, h) = loadImage(path) else {
        hadFailure = true
        results.append(ImageResult(image: path, width: 0, height: 0, error: "无法读取图片（不存在或格式不支持）"))
        continue
    }
    var r = ImageResult(image: path, width: w, height: h, error: nil)
    do {
        let cmd = opts.command
        if cmd == "ocr" || cmd == "all" {
            let (items, full) = try runOCR(cg, opts)
            r.ocr = items
            r.ocrFullText = full
        }
        if cmd == "classify" || cmd == "all" { r.classify = try runClassify(cg, opts) }
        if cmd == "faces" || cmd == "all" { r.faces = try runFaces(cg, opts) }
        if cmd == "bodies" || cmd == "all" { r.bodies = try runBodies(cg, opts) }
        if cmd == "barcodes" || cmd == "all" { r.barcodes = try runBarcodes(cg, opts) }
        if cmd == "salient" || cmd == "all" { r.salient = try runSalient(cg, opts) }
    } catch {
        hadFailure = true
        r.error = "Vision 请求失败: \(error.localizedDescription)"
    }
    results.append(r)
}

if opts.json {
    let enc = JSONEncoder()
    enc.outputFormatting = [.prettyPrinted, .sortedKeys, .withoutEscapingSlashes]
    if let data = try? enc.encode(results), let s = String(data: data, encoding: .utf8) {
        print(s)
    }
} else {
    for r in results { render(r, opts) }
}

exit(hadFailure ? 1 : 0)
