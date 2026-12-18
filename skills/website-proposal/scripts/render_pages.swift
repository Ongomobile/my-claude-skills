// Render every page of a PDF to PNG (no pdftoppm on this Mac).
// Usage: swift render_pages.swift <file.pdf> <out_dir>
import PDFKit
import AppKit

let doc = PDFDocument(url: URL(fileURLWithPath: CommandLine.arguments[1]))!
print("pages:", doc.pageCount)
for i in 0..<doc.pageCount {
    let page = doc.page(at: i)!
    let img = page.thumbnail(of: NSSize(width: 850, height: 1100), for: .mediaBox)
    let rep = NSBitmapImageRep(data: img.tiffRepresentation!)!
    try! rep.representation(using: .png, properties: [:])!
        .write(to: URL(fileURLWithPath: "\(CommandLine.arguments[2])/p\(i + 1).png"))
}
