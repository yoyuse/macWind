//
//  Helper.swift
//  macWind
//
//  Created by YUSE Yosihiro on 26/01/24.
//

import Cocoa

// MARK: - helper

private let sharedController: HelperController = HelperController()

class HelperController: NSObject {
    var helperPanel: HelperPanel
    var helperTimer: Timer?
    var opacity: Int = 100

    static var shared: HelperController { get { return sharedController } }

    override init() {
        helperPanel = HelperPanel(contentRect: NSRect(x: 0, y: 0, width: 16, height: 16), styleMask: [.borderless], backing: .buffered, defer: false)
        helperPanel.becomesKeyOnlyIfNeeded = false
        helperPanel.hasShadow = false
        helperPanel.hidesOnDeactivate = false
        helperPanel.isFloatingPanel = true
        helperPanel.level = .statusBar // .floating
        //
        helperTimer = nil
    }

    func showHelper(cursorRect: NSRect, string: String, fadeDelay: Double? = nil) {
        helperPanel.imageView.image = nil
        helperPanel.imageView.alphaValue = 0
        //
        helperPanel.vkbView.alphaValue = 0
        //
        helperPanel.label.alphaValue = 1
        helperPanel.label.stringValue = string
        helperPanel.label.sizeToFit()
        helperPanel.setFrame(helperPanel.label.frame, display: true)
        //
        helperPanel.backgroundColor = .textBackgroundColor
        // helperPanel.hasShadow = false
        helperPanel.isOpaque = true
        //
        showHelper(cursorRect: cursorRect, fadeDelay: fadeDelay)
    }

    func showHelper(cursorRect: NSRect, image: NSImage) {
        helperPanel.imageView.image = image
        helperPanel.imageView.alphaValue = 1
        //
        helperPanel.label.stringValue = ""
        helperPanel.label.alphaValue = 0
        //
        helperPanel.vkbView.alphaValue = 0
        //
        helperPanel.setFrame(helperPanel.imageView.frame, display: true)
        //
        helperPanel.backgroundColor = .clear
        // helperPanel.hasShadow = false
        helperPanel.isOpaque = false
        //
        showHelper(cursorRect: cursorRect, fadeDelay: 1.0)
    }

    // //
    func showHelper(cursorRect: NSRect, state: Any, info: String = "") {
        helperPanel.label.stringValue = ""
        helperPanel.imageView.image = nil
        helperPanel.vkbView.state = state
        helperPanel.vkbView.info = info
        helperPanel.label.alphaValue = 0
        helperPanel.imageView.alphaValue = 0
        helperPanel.vkbView.alphaValue = 1
        //
        helperPanel.setFrame(helperPanel.vkbView.frame, display: true)
        //
        helperPanel.backgroundColor = .textBackgroundColor
        helperPanel.isOpaque = true
        helperPanel.hasShadow = false // true
        //
        showHelper(cursorRect: cursorRect, fadeDelay: nil)
    }

    func showHelper(cursorRect: NSRect, fadeDelay: Double? = nil) {
        var frame = helperPanel.frame
        frame.origin = cursorRect.origin
        frame.origin.y -= frame.size.height
        // for panel not to go out of screen
        if frame.origin.y < 0 { frame.origin.y = cursorRect.origin.y + cursorRect.height }
        if let x = NSScreen.main?.frame.maxX, x < frame.maxX { frame.origin.x = x - frame.size.width }
        helperPanel.setFrameOrigin(frame.origin)
        //
        helperPanel.alphaValue = 1.0
        //
        helperPanel.orderFront(nil)
        //
        helperTimer?.invalidate()
        //
        opacity = 100
        //
        if let fadeDelay = fadeDelay {
            helperTimer = Timer.scheduledTimer(timeInterval: fadeDelay, target: self, selector: #selector(helperFadeStart(timer:)), userInfo: nil, repeats: false)
        }
    }

    func hideHelper() {
        helperPanel.orderOut(nil)
    }

    // HIDEPOSTVIEW
    /*
    func hideHelper(fadeDelay: Double) {
        helperTimer?.invalidate()
        opacity = 100
        helperTimer = Timer.scheduledTimer(timeInterval: fadeDelay, target: self, selector: #selector(helperFadeStart(timer:)), userInfo: nil, repeats: false)
    }
     */
    // /HIDEPOSTVIEW

    @objc func helperFadeStart(timer: Timer) {
        helperTimer?.invalidate()
        helperTimer = Timer.scheduledTimer(timeInterval: 0.05, target: self, selector: #selector(helperFade(timer:)), userInfo: nil, repeats: true)
    }

    @objc func helperFade(timer: Timer) {
        opacity -= 5
        //
        if opacity <= 0 {
            hideHelper()
            helperTimer?.invalidate()
            helperTimer = nil
        } else { helperPanel.alphaValue = CGFloat(opacity) / 100.0 }
    }
}

class HelperPanel: NSPanel {
    override var canBecomeMain: Bool { return true }
    override var canBecomeKey: Bool { return true }

    var label: NSTextField
    var imageView: MyImageView
    // //
    var vkbView: VKBView

    override init(contentRect: NSRect, styleMask style: NSWindow.StyleMask, backing backingStoreType: NSWindow.BackingStoreType, defer flag: Bool) {
        label = NSTextField(labelWithString: "")
        imageView = MyImageView(image: NSImage(named: "status-icon")!)
        // //
        vkbView = VKBView()
        //
        super.init(contentRect: contentRect, styleMask: style, backing: backingStoreType, defer: flag)
        //
        // backgroundColor = .textBackgroundColor
        guard let view = contentView else { return }
        view.addSubview(label)
        label.setFrameOrigin(view.frame.origin)
        label.setFrameSize(view.frame.size)
        label.wantsLayer = true
        label.layer?.borderColor = NSColor.textColor.cgColor
        // label.alignment = .center
        label.alignment = .natural
        label.isBordered = true
        label.font = NSFont.systemFont(ofSize: 14.0)
        //
        imageView.imageScaling = .scaleProportionallyUpOrDown
        view.addSubview(imageView)
        imageView.setFrameOrigin(view.frame.origin)
        imageView.setFrameSize(view.frame.size)
        // //
        view.addSubview(vkbView)
    }
}

// MARK: - virtual keyboard

class VKBView: NSView {
    static let margin: CGFloat = 4.5 // 6.5
    static let keySize: CGFloat = 18
    static let fontSize: CGFloat = 13
    static let gap: CGFloat = 9
    static let barSize: CGFloat = 18
    static let barFontSize: CGFloat = 13

    var style: NSMutableParagraphStyle
    var stringAttributes: [NSAttributedString.Key:Any]
    var functionAttributes: [NSAttributedString.Key:Any]
    var barStyle: NSMutableParagraphStyle
    var barAttributes: [NSAttributedString.Key:Any]

    open var state: Any = "" { didSet { needsDisplay = true } } // XXX
    open var info: String = "" { didSet { needsDisplay = true } }

    override init(frame rect: NSRect) {
        style = NSParagraphStyle.default.mutableCopy() as! NSMutableParagraphStyle
        style.alignment = .center
        barStyle = NSParagraphStyle.default.mutableCopy() as! NSMutableParagraphStyle
        barStyle.alignment = .center // .left

        stringAttributes = [NSAttributedString.Key.foregroundColor: NSColor.textColor, NSAttributedString.Key.font: NSFont(name: "Hiragino Sans W2", size: VKBView.fontSize) ?? NSFont.systemFont(ofSize: VKBView.fontSize), NSAttributedString.Key.paragraphStyle: style]
        functionAttributes = [NSAttributedString.Key.foregroundColor: NSColor.systemTeal, NSAttributedString.Key.font: NSFont(name: "Hiragino Sans W2", size: VKBView.fontSize) ?? NSFont.systemFont(ofSize: VKBView.fontSize), NSAttributedString.Key.paragraphStyle: style]
        barAttributes = [NSAttributedString.Key.foregroundColor: NSColor.systemTeal,
                         NSAttributedString.Key.font: NSFont.monospacedDigitSystemFont(ofSize: VKBView.barFontSize, weight: .light), NSAttributedString.Key.paragraphStyle: barStyle]

        super.init(frame: NSRect(x: 0, y: 0, width: VKBView.keySize * 10 + VKBView.gap + VKBView.margin * 2, height: VKBView.keySize * 4 + VKBView.barSize + VKBView.margin * 2))
    }

    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }

    override func draw(_ dirtyRect: NSRect) {
        super.draw(dirtyRect)

        // Drawing code here.
        drawFrame()
        drawTable()
        drawBar()
    }

    func drawFrame() {
        let path = NSBezierPath(rect: CGRect(x: 0, y: 0, width: VKBView.keySize * 10 + VKBView.gap + VKBView.margin * 2, height: VKBView.keySize * 4 + VKBView.barSize + VKBView.margin * 2))
        path.lineWidth = 1
        // NSColor.controlShadowColor.set()
        // NSColor.separatorColor.set()
        // NSColor.gridColor.set()
        // NSColor.windowFrameTextColor.set()
        NSColor.systemGray.set()
        path.stroke()
    }

    func drawTable() {
        guard let tbl: [Any?] = state as? [Any?] else { return }
        let empty = "◯" // "-"
        for i in 0..<40 {
            let x: CGFloat = CGFloat(i % 10)
            var y: CGFloat = CGFloat(i / 10)
            y = 3 - y

            var str: String
            var attributes: [NSAttributedString.Key:Any]
            if i < tbl.count {
                switch tbl[i] {
                case nil: str = empty; attributes = functionAttributes
                case let s as String: str = s; attributes = stringAttributes
                    switch str {
                    case "": str = empty; attributes = functionAttributes
                    // case kVS_Bushu: str = "◆"; attributes = functionAttributes
                    // case kVS_Maze: str = "◇"; attributes = functionAttributes
                    default: break
                    }
                // case _ as [Any?]: str = "+"; attributes = functionAttributes
                default: str = "?"; attributes = functionAttributes
                }
                str.draw(in: NSRect(x: VKBView.margin + VKBView.keySize * x + (4 < x ? VKBView.gap : 0), y: VKBView.margin + VKBView.keySize * y + VKBView.barSize, width: VKBView.keySize, height: (VKBView.keySize + VKBView.fontSize) / 2.0), withAttributes: attributes)
            }
        }
    }

    func drawBar() {
        if info.isEmpty { return }
        info.draw(in: NSRect(x: VKBView.margin, y: VKBView.margin, width: VKBView.keySize * 10 + VKBView.gap, height: (VKBView.barSize + VKBView.barFontSize) / 2.0), withAttributes: barAttributes)
    }
}

// MARK: - no interpolation
// - Scale NSImage up into NSImageView :: michaelspahn.de — Hello.
// - https://michaelspahn.de/posts/nsimage-up-into-nsimageview/
class MyImageView: NSImageView {
    override func draw(_ dirtyRect: NSRect) {
        NSGraphicsContext.current!.imageInterpolation = .none
        super.draw(dirtyRect)
    }
}
