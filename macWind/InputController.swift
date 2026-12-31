//
//  InputController.swift
//  macWind
//
//  Created by YUSE Yosihiro on 26/01/24.
//

import Cocoa
import InputMethodKit

func Log(_ string: String) { NSLog("■ %@", string) }

enum CommitType {
    case roman
    case yomi
    case hankakuKana
    case hiragana
    case katakana
    case kanji
    case zenkakuASCII
}

@objc(InputController)
class InputController: IMKInputController {
    //
    var romanRules: [String:String] = [:]
    var builtinRomanRules: [String:String] = [
        "a":"ｱ", "i":"ｲ", "u":"ｳ", "e":"ｴ", "o":"ｵ",
        "ka":"ｶ", "ki":"ｷ", "ku":"ｸ", "ke":"ｹ", "ko":"ｺ",
        "ca":"ｶ", "ci":"ｷ", "cu":"ｸ", "ce":"ｹ", "co":"ｺ",
        "sa":"ｻ", "si":"ｼ", "su":"ｽ", "se":"ｾ", "so":"ｿ",
        "ta":"ﾀ", "ti":"ﾁ", "tu":"ﾂ", "te":"ﾃ", "to":"ﾄ",
        "tsa":"ﾂｧ", "tsi":"ﾂｨ", "tsu":"ﾂ", "tse":"ﾂｪ", "tso":"ﾂｫ",
        "na":"ﾅ", "ni":"ﾆ", "nu":"ﾇ", "ne":"ﾈ", "no":"ﾉ",
        "ha":"ﾊ", "hi":"ﾋ", "hu":"ﾌ", "he":"ﾍ", "ho":"ﾎ",
        "fa":"ﾌｧ", "fi":"ﾌｨ", "fu":"ﾌ", "fe":"ﾌｪ", "fo":"ﾌｫ",
        "ma":"ﾏ", "mi":"ﾐ", "mu":"ﾑ", "me":"ﾒ", "mo":"ﾓ",
        "ya":"ﾔ", "yi":"ｲ", "yu":"ﾕ", "ye":"ｲｪ", "yo":"ﾖ",
        "ra":"ﾗ", "ri":"ﾘ", "ru":"ﾙ", "re":"ﾚ", "ro":"ﾛ",
        "wa":"ﾜ", "wi":"ｳｨ", "wu":"ｳ", "we":"ｳｪ", "wo":"ｦ",
        "ga":"ｶﾞ", "gi":"ｷﾞ", "gu":"ｸﾞ", "ge":"ｹﾞ", "go":"ｺﾞ",
        "za":"ｻﾞ", "zi":"ｼﾞ", "zu":"ｽﾞ", "ze":"ｾﾞ", "zo":"ｿﾞ",
        "da":"ﾀﾞ", "di":"ﾁﾞ", "du":"ﾂﾞ", "de":"ﾃﾞ", "do":"ﾄﾞ",
        "ba":"ﾊﾞ", "bi":"ﾋﾞ", "bu":"ﾌﾞ", "be":"ﾍﾞ", "bo":"ﾎﾞ",
        "pa":"ﾊﾟ", "pi":"ﾋﾟ", "pu":"ﾌﾟ", "pe":"ﾍﾟ", "po":"ﾎﾟ",
        "kya":"ｷｬ", "kyu":"ｷｭ", "kye":"ｷｪ", "kyo":"ｷｮ",
        "cya":"ｷｬ", "cyu":"ｷｭ", "cye":"ｷｪ", "cyo":"ｷｮ",
        "sya":"ｼｬ", "syu":"ｼｭ", "sye":"ｼｪ", "syo":"ｼｮ",
        "sha":"ｼｬ", "shi":"ｼ", "shu":"ｼｭ", "she":"ｼｪ", "sho":"ｼｮ",
        "tya":"ﾁｬ", "tyu":"ﾁｭ", "tye":"ﾁｪ", "tyo":"ﾁｮ",
        "cha":"ﾁｬ", "chi":"ﾁ", "chu":"ﾁｭ", "che":"ﾁｪ", "cho":"ﾁｮ",
        "nya":"ﾆｬ", "nyu":"ﾆｭ", "nye":"ﾆｪ", "nyo":"ﾆｮ",
        "hya":"ﾋｬ", "hyu":"ﾋｭ", "hye":"ﾋｪ", "hyo":"ﾋｮ",
        "mya":"ﾐｬ", "myu":"ﾐｭ", "mye":"ﾐｪ", "myo":"ﾐｮ",
        "rya":"ﾘｬ", "ryu":"ﾘｭ", "rye":"ﾘｪ", "ryo":"ﾘｮ",
        "gya":"ｷﾞｬ", "gyu":"ｷﾞｭ", "gye":"ｷﾞｪ", "gyo":"ｷﾞｮ",
        "zya":"ｼﾞｬ", "zyu":"ｼﾞｭ", "zye":"ｼﾞｪ", "zyo":"ｼﾞｮ",
        "ja":"ｼﾞｬ", "ji":"ｼﾞ", "ju":"ｼﾞｭ", "je":"ｼﾞｪ", "jo":"ｼﾞｮ",
        "dya":"ﾁﾞｬ", "dyu":"ﾁﾞｭ", "dye":"ﾁﾞｪ", "dyo":"ﾁﾞｮ",
        "bya":"ﾋﾞｬ", "byu":"ﾋﾞｭ", "bye":"ﾋﾞｪ", "byo":"ﾋﾞｮ",
        "pya":"ﾋﾟｬ", "pyu":"ﾋﾟｭ", "pye":"ﾋﾟｪ", "pyo":"ﾋﾟｮ",
        "va":"ｳﾞｧ", "vi":"ｳﾞｨ", "vu":"ｳﾞ", "ve":"ｳﾞｪ", "vo":"ｳﾞｫ",
        "kwa":"ｸｧ", "kwi":"ｸｨ", "kwu":"ｸｩ", "kwe":"ｸｪ", "kwo":"ｸｫ",
        "gwa":"ｸﾞｧ", "gwi":"ｸﾞｨ", "gwu":"ｸﾞｩ", "gwe":"ｸﾞｪ", "gwo":"ｸﾞｫ",
        "gva":"ｸﾞﾜﾟ", "qwa":"ｸﾜﾟ", "bwa":"ﾌﾞﾜﾟ",
        "dha":"ﾀﾞｧ", "dhi":"ﾃﾞｨ", "dhu":"ﾄﾞｩ", "dhe":"ﾃﾞｪ", "dho":"ﾄﾞｫ",
        "dxa":"ﾃﾞｬ", "dxu":"ﾃﾞｭ", "dxo":"ﾃﾞｮ",
        "tha":"ﾀｧ", "thi":"ﾃｨ", "thu":"ﾄｩ", "the":"ﾃｪ", "tho":"ﾄｫ",
        "txa":"ﾂｧ", "txi":"ﾂｨ", "txu":"ﾂｩ", "txe":"ﾂｪ", "txo":"ﾂｫ",
        "xa":"ｧ", "xi":"ｨ", "xu":"ｩ", "xe":"ｪ", "xo":"ｫ",
        "la":"ｧ", "li":"ｨ", "lu":"ｩ", "le":"ｪ", "lo":"ｫ",
        "lya":"ｬ", "lyu":"ｭ", "lyo":"ｮ", "tzu":"ｯ",
        "n":"ﾝ",
        "nn":"ﾝ",
        "qa":"ｶﾟ", "qe":"ｹﾟ", "wxa":"ﾜﾟ", "wwi":"ｲﾟ", "wwe":"ｴﾟ",
        "b":"ｯ", "c":"ｯ", "d":"ｯ", "f":"ｯ", "g":"ｯ",
        "h":"ｯ", "j":"ｯ", "k":"ｯ", "l":"ｯ", "m":"ｯ",
        "p":"ｯ", "q":"ｯ", "r":"ｯ", "s":"ｯ", "t":"ｯ",
        "v":"ｯ", "w":"ｯ", "x":"ｯ", "y":"ｯ", "z":"ｯ",
        "-":"ｰ",
        ",":"､", ".":"｡", "/":"･",
        "[":"｢", "]":"｣",
        ":":":"
    ]
    // var punctRulesKutouten: [String:String] = [".":"｡", ",":"､", "/":"･"]
    // var punctRulesPeriodComma: [String:String] = ["/":"･"]
    var punctRules: [String:String] = ["｡":".", "､":","]
    var dashRules: [String:String] = ["～":"〜", "―":"—"]
    //
    var romanPattern: NSRegularExpression?
    var printable: CharacterSet
    var roman: String = "" { didSet { autoPreview() } }
    var yomi: String { get { return romanToYomi(roman) } }
    var hankakuKana: String { get { return romanToKana(roman) } }
    // var hiragana: String { get { return romanToKana(roman).hankakuToZenkaku(asciiToZenkaku: !optHankakuASCII).katakanaToHiragana() } }
    // var katakana: String { get { return romanToKana(roman).hankakuToZenkaku(asciiToZenkaku: !optHankakuASCII) } }
    var hiragana: String { get { return romanToKana(roman).hankakuToZenkaku().katakanaToHiragana() } }
    var katakana: String { get { return romanToKana(roman).hankakuToZenkaku() } }
    var kanji: String = ""
    var zenkakuASCII: String { get { return roman.hankakuToZenkaku() } }
    var lastRoman: String = ""
    var lastCommit: String = ""
    var filters: [[String?]] = []
    // client
    var currentClient: IMKTextInput?
    // eisu mode
    var eisuMode: Bool = false {
        didSet { if let client = currentClient { showMode(client) } }
    }
    // options
    var optDvorak: Bool = false
    var optKanaPreview: Bool = false { didSet { autoPreview() } }
    var optYomisPostview: Bool = false { didSet { if !optYomisPostview && isEmpty { hidePreview() } } } // XXX
    var optZenkakuSpace: Bool = false
    var optPeriodComma: Bool = false
    var optDash: Bool = false
    // var optHankakuASCII: Bool = false
    // direct mode
    var bundleIdentifier: String?
    var directMode: Bool {
        get {
            guard let client = bundleIdentifier else { return false }
            let directClients = UserDefaults.standard.array(forKey: "directClients") as? [String] ?? []
            return directClients.contains(client)
        }
        set {
            guard let client = bundleIdentifier else { return }
            var directClients = UserDefaults.standard.array(forKey: "directClients") as? [String] ?? []
            if newValue { directClients.insertUnique(client) }
            else { directClients.removeAll(where: { $0 == client }) }
            UserDefaults.standard.set(directClients, forKey: "directClients")
        }
    }
    // badorder
    // アプリ A からアプリ B に切り替えたときに,
    // B の activateServer(_:) → A の deactivateServer(_:)
    // の順序で実行されることがあるのを検知したい
    static var sharedBundleIdentifier: String?
    // /badorder
    // //
    var keysQWERTY = "1234567890qwertyuiopasdfghjkl;zxcvbnm,./".map { $0 }
    var keysDvorak = "1234567890',.pyfgcrlaoeuidhtns;qjkxbmwvz".map { $0 }
    var keys: [String.Element] { get { return optDvorak ? keysDvorak : keysQWERTY } }
    var dic: [String:[[String?]]] = [:]
    var kanjiToYomis: [String:[String]] = [:]
    var pages: [[String?]]? = nil
    var pageNo: Int = 0
    var page: [String?]? {
        get {
            guard let pages = pages else { return nil }
            guard 0 < pages.count && 0 <= pageNo  && pageNo < pages.count else { return nil }
            return pages[pageNo]
        }
    }
    var converting: Bool {
        get {
            guard let pages = pages else { return false }
            return 0 < pages.count
        }
    }
    // MODETIPS
    var timer: Timer = Timer()
    // /MODETIPS
    var restartOnDeactivate: Bool = false
    // WINDOW
    var configPanel: NSPanel?
    var dicPopUpButton = NSPopUpButton(frame: .zero, pullsDown: false)
    var romanRulesPopUpButton = NSPopUpButton(frame: .zero, pullsDown: false)
    var dicFilename: String? {
        get { return UserDefaults.standard.string(forKey: "dicFilename") }
        set(filename) { UserDefaults.standard.set(filename, forKey: "dicFilename") }
    }
    var romanRulesFilename: String? {
        get { return UserDefaults.standard.string(forKey: "romanRulesFilename") }
        set(filename) { UserDefaults.standard.set(filename, forKey: "romanRulesFilename") }
    }
    var builtinName = "(built-in)"
    // /WINDOW

    // MARK: - init
    override init!(server: IMKServer!, delegate: Any!, client inputClient: Any!) {
        printable = CharacterSet.alphanumerics.union(CharacterSet.punctuationCharacters).union(.symbols) // XXX
        //
        super.init(server: server, delegate: delegate, client: inputClient)
        //
        // options
        UserDefaults.standard.register(defaults: ["optDvorak": false])
        optDvorak = UserDefaults.standard.bool(forKey: "optDvorak")
        UserDefaults.standard.register(defaults: ["optKanaPreview": false])
        optKanaPreview = UserDefaults.standard.bool(forKey: "optKanaPreview")
        UserDefaults.standard.register(defaults: ["optYomisPostview": false])
        optYomisPostview = UserDefaults.standard.bool(forKey: "optYomisPostview")
        UserDefaults.standard.register(defaults: ["optZenkakuSpace": false])
        optZenkakuSpace = UserDefaults.standard.bool(forKey: "optZenkakuSpace")
        UserDefaults.standard.register(defaults: ["optPeriodComma": false])
        optPeriodComma = UserDefaults.standard.bool(forKey: "optPeriodComma")
        UserDefaults.standard.register(defaults: ["optDash": false])
        optDash = UserDefaults.standard.bool(forKey: "optDash")
        // UserDefaults.standard.register(defaults: ["optHankakuASCII": false])
        // optHankakuASCII = UserDefaults.standard.bool(forKey: "optHankakuASCII")
        // WINDOW
        UserDefaults.standard.register(defaults: ["dicFilename": builtinName])
        UserDefaults.standard.register(defaults: ["romanRulesFilename": builtinName])
        // /WINDOW
        // direct mode
        if let textInput = inputClient as? IMKTextInput {
            bundleIdentifier = textInput.bundleIdentifier()
        }
        // dic
        if let dic = Cache.shared.object(forKey: "dic" as AnyObject), let kanjiToYomis = Cache.shared.object(forKey: "kanjiToYomis" as AnyObject) {
            self.dic = dic as! [String:[[String?]]]
            self.kanjiToYomis = kanjiToYomis as! [String:[String]]
        } else { loadDic(filename: dicFilename ?? builtinName) }
        // roman rules
        if let romanRules = Cache.shared.object(forKey: "romanRules" as AnyObject), let romanPattern = Cache.shared.object(forKey: "romanPattern" as AnyObject) {
            self.romanRules = romanRules as! [String:String]
            self.romanPattern = romanPattern as? NSRegularExpression
        } else { loadRomanRules(filename: romanRulesFilename ?? builtinName) }
    }

    // MARK: - load
    func loadDic(filename: String) {
        var realpath = filename
        if filename == builtinName {
            guard let builtinDic = Bundle.main.path(forResource: "kanjidic_sms_utf8", ofType: "txt") else { return }
            realpath = builtinDic
            if readDic(realpath) { dicFilename = builtinName } else { return }
        } else {
            guard let appSupportURL = getApplicationSupportDirectory() else { return }
            let userpath = appSupportURL.appendingPathComponent(filename).resolvingSymlinksInPath().path
            realpath = userpath
            if readDic(realpath) { dicFilename = filename }
            else {
                guard let builtinDic = Bundle.main.path(forResource: "kanjidic_sms_utf8", ofType: "txt") else { return }
                realpath = builtinDic
                if readDic(realpath) { dicFilename = builtinName } else { return }
            }
        }
        // Log(realpath)
        Cache.shared.setObject(dic as AnyObject, forKey: "dic" as AnyObject)
        Cache.shared.setObject(kanjiToYomis as AnyObject, forKey: "kanjiToYomis" as AnyObject)
    }

    func loadRomanRules(filename: String) {
        var realpath = filename
        if filename == builtinName {
            romanRules = builtinRomanRules
            romanRulesFilename = builtinName
        } else {
            guard let appSupportURL = getApplicationSupportDirectory() else { return }
            let userpath = appSupportURL.appendingPathComponent(filename).resolvingSymlinksInPath().path
            realpath = userpath
            // Log(realpath)
            if readRomanRules(realpath) { romanRulesFilename = filename }
            else {
                romanRules = builtinRomanRules
                romanRulesFilename = builtinName
            }
        }
        romanPattern = makeRomanPattern(rules: romanRules)
        Cache.shared.setObject(romanRules as AnyObject, forKey: "romanRules" as AnyObject)
        Cache.shared.setObject(romanPattern as AnyObject, forKey: "romanPattern" as AnyObject)
    }

    // MARK: - dic
    @discardableResult
    func readDic(_ path: String) -> Bool {
        do {
            // clear
            dic = [:]
            kanjiToYomis = [:]
            //
            let nsPattern = try NSRegularExpression(pattern: String(repeating: "(  |!-|[^ ])", count: 40))
            let buf = try String(contentsOfFile: path, encoding: .utf8)
            // BADHACK
            // XXX: 読みが半角の濁点・半濁点で始まる場合に直前の "YOMI:" の ":" に結合してしまい "YOMI:" で分割できない
            // XXX: "YOMI" で分割し ":" + 濁点 や ":" + 半濁点 のケースを個別に処理して最後に残った ":" を除去する
            // XXX: 読みに ":" が含まれていないことを前提にしている
            // let yomiPagesArray = buf.components(separatedBy: "#YOMI:").filter { !$0.isEmpty }
            let dakuten = "\u{ff9e}" // 半角の濁点
            let handakuten = "\u{ff9f}" // 半角の半濁点
            let yomiPagesArray = buf.components(separatedBy: "#YOMI").filter { !$0.isEmpty } .map {
                $0.replacingOccurrences(of: ":" + dakuten + dakuten, with: dakuten + dakuten).replacingOccurrences(of: ":" + handakuten + handakuten, with: handakuten + handakuten).replacingOccurrences(of: ":" + dakuten, with: dakuten).replacingOccurrences(of: ":" + handakuten, with: handakuten).replacingOccurrences(of: ":", with: "")
            }
            // /BADHACK
            yomiPagesArray.forEach { yomiPages in
                var lines = yomiPages.components(separatedBy: "\n")
                let yomi = lines.removeFirst()
                let pages = lines.joined(separator: "\n").components(separatedBy: "\n#\n").map { $0.replacingOccurrences(of: "\n", with: "") }.filter { !$0.isEmpty }
                self.dic[yomi] = pages.map { page -> [String?] in
                    var ret: [String?] = []
                    // var str = page
                    let str = page
                    if let match = nsPattern.firstMatch(in: str, range: NSRange(location: 0, length: (str as NSString).length)) {
                        let nsPage = str as NSString
                        for i in 1...40 {
                            let ch = nsPage.substring(with: match.range(at: i))
                            ret.append(ch == "  " || ch == "!-" ? nil : ch)
                            //
                            if ch == "  " || ch == "!-" { continue }
                            if self.kanjiToYomis[ch] == nil { self.kanjiToYomis[ch] = Array() }
                            self.kanjiToYomis[ch]!.append(yomi)
                        }
                    }
                    return ret
                }
            }
        } catch let error { print(error.localizedDescription); return false }
        return true
    }

    func lookPages(_ yomi: String) -> [[String?]]? {
        let pages = dic[yomi]
        return pages
    }

    func updateView() {
        guard let page = page else { autoPreview(); return }
        guard let client = currentClient else { return }
        let info = "\(pageNo + 1)/\(pages!.count)"
        showVKB(client, state: page, info: info)
    }

    // MARK: - romanRules
    @discardableResult
    func readRomanRules(_ path: String) -> Bool {
        do {
            romanRules = [:]
            //
            let buf = try String(contentsOfFile: path, encoding: .utf8)
            buf.enumerateLines { [weak self] (line, stop) in
                let ary = line.components(separatedBy: "\t")
                if 2 <= ary.count {
                    let roman = ary[0]
                    var kana = ary[1]
                    kana = kana == "゛" ? "\u{ff9e}" : kana == "゜" ? "\u{ff9f}" : kana.hiraganaToKatakana().zenkakuToHankaku()
                    guard let self = self else { return }
                    self.romanRules[roman] = kana
                }
            }
        } catch let error { print(error.localizedDescription); return false }
        return true
    }

    // MARK: - romanToKana
    func makeRomanPattern(rules: [String:String]) -> NSRegularExpression? {
        let sorted = rules.sorted { $1.key.count < $0.key.count } .map { $0.key }
        let pattern = sorted.map { NSRegularExpression.escapedPattern(for: $0) } .joined(separator: "|")
        // return try? NSRegularExpression(pattern: "(.*?)(\(pattern))(.*)$")
        return try? NSRegularExpression(pattern: "(.*?)(\(pattern))(.*)$", options: .caseInsensitive)
    }

    /*
    func romanToKana(_ string: String) -> String {
        var ret = romanToYomi(string)
        let rules = optPeriodComma ? punctRulesPeriodComma : punctRulesKutouten
        for rule in rules { ret = ret.replacingOccurrences(of: rule.key, with: rule.value) }
        return ret
    }

    func romanToYomi(_ romanString: String) -> String {
        var roman = romanString
        guard let regex = romanPattern else { return roman }
        var ret = ""
        while let match = regex.firstMatch(in: roman, range: NSRange(location: 0, length: (roman as NSString).length)) {
            let nsRoman = roman as NSString
            let noKana = nsRoman.substring(with: match.range(at: 1))
            let match2 = nsRoman.substring(with: match.range(at: 2)) as String
            let kana = romanRules[match2] ?? romanRules[match2.lowercased()] ?? match2
            ret += noKana + kana // XXX
            roman = nsRoman.substring(with: match.range(at: 3))
        }
        return ret + roman
    }
     */

    func romanToKana(_ string: String) -> String {
        var ret = romanToYomi(string, kutouten: true)
        if optPeriodComma {
            for rule in punctRules { ret = ret.replacingOccurrences(of: rule.key, with: rule.value)}
        }
        return ret
    }

    func romanToYomi(_ romanString: String, kutouten: Bool = false) -> String {
        var roman = romanString
        guard let regex = romanPattern else { return roman }
        var ret = ""
        while let match = regex.firstMatch(in: roman, range: NSRange(location: 0, length: (roman as NSString).length)) {
            let nsRoman = roman as NSString
            let noKana = nsRoman.substring(with: match.range(at: 1))
            let match2 = nsRoman.substring(with: match.range(at: 2)) as String
            let kana = romanRules[match2] ?? romanRules[match2.lowercased()] ?? match2
            ret += noKana + kana // XXX
            roman = nsRoman.substring(with: match.range(at: 3))
        }
        ret = ret + roman
        if !kutouten {
            for rule in punctRules { ret = ret.replacingOccurrences(of: rule.key, with: rule.value)}
        }
        return ret
    }

    // MARK: - menu
    override func menu() -> NSMenu! {
        let bundleName: String? = Bundle.main.object(forInfoDictionaryKey: "CFBundleName") as? String
        let menu = NSMenu(title: bundleName ?? "?")
        var menuItem: NSMenuItem
        // version
        menu.addItem(withTitle: "Version " + versionString(), action: nil, keyEquivalent: "")
        //
        menu.addItem(.separator())
        // eisu mode
        menuItem = NSMenuItem(title: "Eisu Mode", action: #selector(toggleEisuMode(_:)), keyEquivalent: "")
        menu.addItem(menuItem)
        menuItem.state = eisuMode ? .on : .off
        //
        menu.addItem(.separator())
        // dvorak keyboard
        menuItem = NSMenuItem(title: "Dvorak Keyboard", action: #selector(toggleDvorak(_:)), keyEquivalent: "")
        menu.addItem(menuItem)
        menuItem.state = optDvorak ? .on : .off
        // kana preview
        menuItem = NSMenuItem(title: "Kana Preview", action: #selector(toggleKanaPreview(_:)), keyEquivalent: "")
        menu.addItem(menuItem)
        menuItem.state = optKanaPreview ? .on : .off
        // yomis postview
        menuItem = NSMenuItem(title: "Yomis Postview", action: #selector(toggleYomisPostview(_:)), keyEquivalent: "")
        menu.addItem(menuItem)
        menuItem.state = optYomisPostview ? .on : .off
        // zenkaku space
        menuItem = NSMenuItem(title: "Zenkaku Space", action: #selector(toggleZenkakuSpace(_:)), keyEquivalent: "")
        menu.addItem(menuItem)
        menuItem.state = optZenkakuSpace ? .on : .off
        // period comma
        menuItem = NSMenuItem(title: "Period / Comma", action: #selector(togglePeriodComma(_:)), keyEquivalent: "")
        menu.addItem(menuItem)
        menuItem.state = optPeriodComma ? .on : .off
        // dash
        menuItem = NSMenuItem(title: "WAVE DASH / EM DASH", action: #selector(toggleDash(_:)), keyEquivalent: "")
        menu.addItem(menuItem)
        menuItem.state = optDash ? .on : .off
        // hankaku ASCII
        // menuItem = NSMenuItem(title: "Hankaku ASCII", action: #selector(toggleHankakuASCII(_:)), keyEquivalent: "")
        // menu.addItem(menuItem)
        // menuItem.state = optHankakuASCII ? .on : .off
        //
        menu.addItem(.separator())
        // WINDOW
        // open config panel
        menuItem = NSMenuItem(title: "Config Panel", action: #selector(toggleConfigPanel(_:)), keyEquivalent: "")
        menu.addItem(menuItem)
        menuItem.state = configPanel != nil && configPanel!.isVisible ? .on : .off
        // /WINDOW
        // WINDOW
        /*
        // open dic directory
        menuItem = NSMenuItem(title: "Open Config Folder", action: #selector(openAppSupport(_:)), keyEquivalent: "")
        menu.addItem(menuItem)
        // reload dic
        menuItem = NSMenuItem(title: "Reload Dic", action: #selector(reloadDic(_:)), keyEquivalent: "")
        menu.addItem(menuItem)
        // reload roman rules
        menuItem = NSMenuItem(title: "Reload Roman Rules", action: #selector(reloadRomanRules(_:)), keyEquivalent: "")
        menu.addItem(menuItem)
        // killall -HUP
        // menuItem = NSMenuItem(title: "Restart macWind", action: #selector(killallHUP(_:)), keyEquivalent: "")
        // menu.addItem(menuItem)
        // kill -HUP
        menuItem = NSMenuItem(title: "kill -HUP", action: #selector(killHUP(_:)), keyEquivalent: "")
        menu.addItem(menuItem)
         */
        // /WINDOW
        //
        menu.addItem(.separator())
        // direct mode
        var localizedName = bundleIdentifier ?? "?"
        if let identifier = bundleIdentifier {
            for app in NSRunningApplication.runningApplications(withBundleIdentifier: identifier) {
                if let name = app.localizedName { localizedName = name; break }
            }
        }
        menuItem = NSMenuItem(title: "Direct Input in “\(localizedName)”", action: #selector(toggleDirectMode(_:)), keyEquivalent: "")
        menu.addItem(menuItem)
        menuItem.state = directMode ? .on : .off
        //
        return menu
    }

    // version string
    private func versionString() -> String {
        let version: String? = Bundle.main.object(forInfoDictionaryKey: "CFBundleShortVersionString") as? String
        let build: String? = Bundle.main.object(forInfoDictionaryKey: "CFBundleVersion") as? String
        return "\(version ?? "unknown") (\(build ?? "unknown"))"
    }

    // eisu mode
    @objc func toggleEisuMode(_ sender: Any) {
        eisuMode.toggle()
    }

    // dvorak keyboard
    @objc func toggleDvorak(_ sender: Any) {
        optDvorak.toggle()
        UserDefaults.standard.set(optDvorak, forKey: "optDvorak")
    }

    // kana preview
    @objc func toggleKanaPreview(_ sender: Any) {
        optKanaPreview.toggle()
        UserDefaults.standard.set(optKanaPreview, forKey: "optKanaPreview")
    }

    // yomis postview
    @objc func toggleYomisPostview(_ sender: Any) {
        optYomisPostview.toggle()
        UserDefaults.standard.set(optYomisPostview, forKey: "optYomisPostview")
    }

    // zenkaku space
    @objc func toggleZenkakuSpace(_ sender: Any) {
        optZenkakuSpace.toggle()
        UserDefaults.standard.set(optZenkakuSpace, forKey: "optZenkakuSpace")
    }

    // period comma
    @objc func togglePeriodComma(_ sender: Any) {
        optPeriodComma.toggle()
        UserDefaults.standard.set(optPeriodComma, forKey: "optPeriodComma")
    }

    // dash
    @objc func toggleDash(_ sender: Any) {
        optDash.toggle()
        UserDefaults.standard.set(optDash, forKey: "optDash")
    }

    // hankaku ASCII
    /*
    @objc func toggleHankakuASCII(_ sender: Any) {
        optHankakuASCII.toggle()
        UserDefaults.standard.set(optHankakuASCII, forKey: "optHankakuASCII")
    }
     */

    // open dic directory
    @objc func openAppSupport(_ sender: Any) {
        guard let appSupportURL = getApplicationSupportDirectory() else { return }
        NSWorkspace.shared.open(appSupportURL)
    }

    // WINDOW
    /*
    // reload dic
    @objc func reloadDic(_ sender: Any) {
        loadDic(filename: "sms_utf8.txt")
    }

    // reload roman rules
    @objc func reloadRomanRules(_ sender: Any) {
        loadRomanRules(filename: "roman_rules.txt")
    }
     */
    // /WINDOW

    // killall -HUP
    /*
    @objc func killallHUP(_ sender: Any) {
        guard let bundleExecutable = Bundle.main.object(forInfoDictionaryKey: "CFBundleExecutable") as? String else { return }
        let killall = "/usr/bin/killall"
        let task = Process()
        task.arguments = ["-HUP", bundleExecutable]
        if #available(macOS 13.0, *) {
            task.executableURL = URL(filePath: killall)
            do { try task.run() } catch { NSLog("Error running command: \(error)") }
        } else {
            // Fallback on earlier versions
            task.launchPath = killall
            task.launch()
            // task.waitUntilExit()
        }
    }
     */

    // kill -HUP
    @objc func killHUP(_ sender: Any) {
        let delay = 3.0
        DispatchQueue.main.asyncAfter(deadline: .now() + delay, execute: { kill(getpid(), SIGHUP) })
        // if let client = currentClient { deactivateServer(client) } // XXX: no effect?
    }

    // direct mode
    @objc func toggleDirectMode(_ sender: Any) {
        directMode.toggle()
    }

    // MARK: - handle input
    // handle
    override func handle(_ event: NSEvent!, client sender: Any!) -> Bool {
        // XXX: hide yomis postview
        if isEmpty { hidePreview() }
        //
        // direct mode
        if directMode {
            switch Int(event.keyCode) {
            case kVK_JIS_Eisu, kVK_JIS_Kana: return true
            default: return false
            }
        }
        //
        guard let client = sender as? IMKTextInput else { return false }
        guard let string = event.characters else { return false }
        guard let kee = KeyEventExpression(event).stringValue else { return false }
        let flags = event.modifierFlags
        //
        switch kee {
        case "eisu", "C-S-u": // 英数モードに入る またはひらがなに変換
            if isEmpty { eisuMode = true; return true }
            commitComposition(client: client, commitType: .hiragana)
            return true
        case "kana", "C-S-i": // 英数モードから抜ける またはカタカナ変換
            if isEmpty { eisuMode = false; return true }
            commitComposition(client: client, commitType: .katakana)
            return true
        case "C-S-o": // 英数モードトグル または無変換
            if isEmpty { eisuMode.toggle(); return true}
            commitComposition(client: client, commitType: .roman)
            return true
        case "space", "C-j":
            if eisuMode { return false }
            if kee == "C-j" && isEmpty { return false }
            if isEmpty {
                if optZenkakuSpace {
                    setPreedit(string: " ")
                    commitComposition(client: client, commitType: .hiragana, remember: false)
                    return true
                }
                return false
            }
            if converting {
                pageNo = (pageNo + 1) % pages!.count
                updateView()
                return true
            }
            var yomis = yomi.components(separatedBy: ":")
            let yomiPrimary = yomis.removeFirst()
            filters = yomis.map { (y) -> [String?] in
                let pages: [[String?]] = lookPages(y) ?? []
                return pages.flatMap { $0 }
            }
            pages = lookPages(yomiPrimary)
            if let pages = pages, 0 < pages.count {
                filters.forEach { (filter) in
                    self.pages = pages.map { (page) in
                        return page.map { (ch) in return filter.contains(ch) ? ch : nil }
                    }
                }
                //
                while 0 < self.pages!.count {
                    if (self.pages!.last!.filter { $0 != nil }.count) == 0 {
                        self.pages!.removeLast()
                    } else { break }
                }
                //
                if pages.count == 0 {
                    self.pages = nil
                    updateView()
                    return true
                }
                pageNo = 0
            }
            updateView()
            return true
        case "S-space":
            if eisuMode { return false }
            if converting {
                if pageNo == 0 { pageNo = pages!.count - 1 }
                else { pageNo -= 1 }
                updateView()
                return true
            }
            if isEmpty {
                if optZenkakuSpace {
                    setPreedit(string: " ")
                    commitComposition(client: client, commitType: .roman, remember: false)
                    return true
                }
                return false
            }
            appendPreedit(string: " ")
            showPreedit(client: client)
            return true
        case "delete", "C-h":
            if eisuMode || isEmpty { return false }
            if converting {
                if pageNo == 0 { pages = nil }
                else { pageNo -= 1 }
                showPreedit(client: client)
                return true
            }
            deleteBackward(client: client)
            return true
        case "return", "C-m", "C-t":
            if eisuMode || isEmpty { return false }
            commitComposition(client: client, commitType: .roman)
            return true
        case "escape", "C-g":
            if eisuMode || isEmpty { return false }
            if converting {
                pages = nil
                showPreedit(client: client)
                return true
            }
            setPreedit(string: "")
            showPreedit(client: client)
            return true
        case "C-u":
            if eisuMode || isEmpty { return false }
            commitComposition(client: client, commitType: .hiragana)
            return true
        case "C-i":
            if eisuMode || isEmpty { return false }
            commitComposition(client: client, commitType: .katakana)
            return true
        case "S-return", "C-o":
            if eisuMode || isEmpty { return false }
            commitComposition(client: client, commitType: .hankakuKana)
            return true
        case "tab", "C-p":
            if eisuMode || isEmpty { return false }
            commitComposition(client: client, commitType: .zenkakuASCII)
            return true
        case "S-eisu", "C-S-r": // 再変換または再入力
            if !eisuMode && isEmpty { revert(client: client) }
            return true
        case "S-kana":
            if eisuMode { return true }
            if converting { return true }
            appendPreedit(string: " ")
            showPreedit(client: client)
            return true
        default: break
        }
        //
        if eisuMode { return false }
        //
        if flags.contains(.control) || flags.contains(.command) {
            // XXX: ???
            commitComposition(client: client, commitType: .roman)
            return false
        }
        //
        // 非印字文字 (矢印キーなど)
        if !printable.contains(string.unicodeScalars.first!) {
            // XXX: ???
            commitComposition(client: client, commitType: .roman)
            return false
        }
        //
        if string == ":" && converting {
            pages = nil
            appendPreedit(string: string)
            showPreedit(client: client)
            return true
        }
        //
        let index = keys.firstIndex(of: string.first!)
        if let index = index, converting, 0 <= index && index < page!.count {
            if let ch = page![index] {
                kanji = ch
                commitComposition(client: client, commitType: .kanji)
                return true
            }
            return true
        }
        //
        pages = nil
        appendPreedit(string: string)
        showPreedit(client: client)
        return true
    }
}

// MARK: - buffer of input controller
private extension InputController {
    // buffer state
    var isEmpty: Bool { get { return roman.isEmpty } }

    // receive key input as string
    /*
    // @discardableResult
    func receive(string: String, client: IMKTextInput) -> Bool {
        appendPreedit(string)
        return false
    }
     */

    // commit when conversion done
    func commitComposition(client: IMKTextInput, replacementRange: NSRange = NSMakeRange(NSNotFound, NSNotFound), commitType: CommitType = .roman, remember: Bool = true) {
        var s = ""
        switch commitType {
        case .roman: s = roman
        case .yomi: s = yomi
        case .hankakuKana: s = hankakuKana
        case .hiragana: s = hiragana
        case .katakana: s = katakana
        case .kanji: s = kanji
        case .zenkakuASCII: s = zenkakuASCII
        }
        //
        var filtered = s
        if commitType == .kanji && optDash {
            for rule in dashRules { filtered = filtered.replacingOccurrences(of: rule.key, with: rule.value) }
        }
        // if commitType == .kanji && optHankakuASCII { filtered = filtered.zenkakuToASCII() }
        //
        if !filtered.isEmpty {
            if remember{
                lastRoman = roman
                lastCommit = filtered
            }
            client.insertText(filtered, replacementRange: replacementRange)
        }
        pages = nil
        clearPreedit()
        showPreedit(client: client)
        // yomis postview
        if optYomisPostview && commitType == .kanji {
            let postView = s + " " + (kanjiToYomis[s] ?? []).unique().joined(separator: ":")
            showPreview(client, string: postView, fadeDelay: 5.0)
            // HIDEPOSTVIEW
            // hidePreview(fadeDelay: 5.0)
            // /HIDEPOSTVIEW
        }
    }

    // backspace
    func deleteBackward(client: IMKTextInput) {
        let _ = roman.popLast()
        showPreedit(client: client)
    }

    // transpose 2 chars before cursor
    func transpose(client: IMKTextInput) {
        if 1 < roman.count {
            let s2 = String(roman.popLast()!)
            let s1 = String(roman.popLast()!)
            setPreedit(string: s2 + s1)
        }
        showPreedit(client: client)
    }

    // get buffer content
    func getPreedit() -> String {
        return roman
    }

    // set buffer content
    func setPreedit(string: String) {
        roman = string
    }

    func appendPreedit(string: String) {
        roman += string
    }

    func clearPreedit() {
        roman = ""
    }

    // show buffer content
    func showPreedit(client: IMKTextInput, replacementRange: NSRange = NSMakeRange(NSNotFound, NSNotFound)) {
        let text = getPreedit()
        client.setMarkedText(text, selectionRange: NSMakeRange(0, (text as NSString).length), replacementRange: replacementRange)
        updateView()
    }

    func showPreedit(client: IMKTextInput, text: String, replacementRange: NSRange = NSMakeRange(NSNotFound, NSNotFound)) {
        client.setMarkedText(text, selectionRange: NSMakeRange(0, (text as NSString).length), replacementRange: replacementRange)
        updateView()
    }
}

// MARK: - mode of input controller
extension InputController {
    // show mode tips when activated
    override func activateServer(_ sender: Any!) {
        super.activateServer(sender)
        //
        // badorder
        Self.sharedBundleIdentifier = bundleIdentifier
        // lg(bundleIdentifier) // /
        // /badorder
        guard let client = sender as? IMKTextInput else { currentClient = nil; return }
        currentClient = client
        // MODETIPS
        // showMode(client)
        timer.invalidate()
        timer = Timer.scheduledTimer(withTimeInterval: 0.05, repeats: false) { _ in self.showMode(client) }
        // Log("activateServer")
        // /MODETIPS
    }

    // MODETIPS
    override func deactivateServer(_ sender: Any!) {
        // badorder
        if Self.sharedBundleIdentifier != bundleIdentifier { }
        else {
            hideMode()
            timer.invalidate()
        }
        // /badorder
        // Log("deactivateServer")
        if restartOnDeactivate {
            // Log("restarting...")
            let delay = 0.1 // 3.0
            DispatchQueue.main.asyncAfter(deadline: .now() + delay, execute: { kill(getpid(), SIGHUP) })
        }
        //
        super.deactivateServer(sender)
    }
    // /MODETIPS

    // show mode tips near cursor
    func showMode(_ client: IMKTextInput) {
        var cursorRect: NSRect = .init()
        let _ = client.attributes(forCharacterIndex: 0, lineHeightRectangle: &cursorRect)
        let image = directMode ? "mode-direct" : bundleIdentifier != nil ? (eisuMode ? "mode-eisu" : "mode-kana") : (eisuMode ? "mode-unknown-eisu" : "mode-unknown-kana")
        HelperController.shared.showHelper(cursorRect: cursorRect, image: NSImage(named: image)!)
    }

    // MODETIPS
    func hideMode() {
        HelperController.shared.hideHelper()
    }
    // /MODETIPS

    // kana preview
    func showPreview(_ client: IMKTextInput, string: String, fadeDelay: Double? = nil) {
        var cursorRect: NSRect = .init()
        let _ = client.attributes(forCharacterIndex: 0, lineHeightRectangle: &cursorRect)
        HelperController.shared.showHelper(cursorRect: cursorRect, string: string, fadeDelay: fadeDelay)
    }

    func hidePreview() {
        HelperController.shared.hideHelper()
    }

    // HIDEPOSTVIEW
    /*
    func hidePreview(fadeDelay: Double) {
        HelperController.shared.hideHelper(fadeDelay: fadeDelay)
    }
     */
    // /HIDEPOSTVIEW

    func autoPreview() {
        if let client = currentClient, optKanaPreview {
            let preview: String = hiragana
            if preview.isEmpty || converting { hidePreview() }
            else { showPreview(client, string: preview) }
        } else { hidePreview() }
    }

    func showVKB(_ client: IMKTextInput, state: Any, info: String = "") {
        var cursorRect: NSRect = .init()
        let _ = client.attributes(forCharacterIndex: 0, lineHeightRectangle: &cursorRect)
        HelperController.shared.showHelper(cursorRect: cursorRect, state: state, info: info)
    }
}

// MARK: - reconvert
extension InputController {
    func revert(client: IMKTextInput) {
        var range = client.selectedRange()
        // REVERTHANKAKUKANA
        // let length = lastCommit.count
        let length = (lastCommit as NSString).length
        // /REVERTHANKAKUKANA
        if range.length == 0 { range = NSMakeRange(range.location - length, length) }
        var actualRange = range
        let string = client.string(from: range, actualRange: &actualRange)
        // Log("lastCommit=\(lastCommit) length=\(length) stirng=\(string ?? "nil")")
        if let string = string, string == lastCommit { } else { actualRange = client.selectedRange() }
        setPreedit(string: lastRoman)
        showPreedit(client: client, replacementRange: actualRange)
    }
}

// MARK: - hiragana/katakana
extension String {
    // - [Swift5] FoundationのapplyingTransformでカタカナをひらがなに変換すると長音符号(ー)が勝手に変換される
    // - https://zenn.dev/en3_hcl/articles/e0ab050b52fc77
    // - 平仮名 (Unicodeのブロック) - Wikipedia
    // - https://ja.wikipedia.org/wiki/%E5%B9%B3%E4%BB%AE%E5%90%8D_(Unicode%E3%81%AE%E3%83%96%E3%83%AD%E3%83%83%E3%82%AF)
    // - 片仮名 (Unicodeのブロック) - Wikipedia
    // - https://ja.wikipedia.org/wiki/%E7%89%87%E4%BB%AE%E5%90%8D_(Unicode%E3%81%AE%E3%83%96%E3%83%AD%E3%83%83%E3%82%AF)

    // ヴヵヶ はカタカナのまま (ゔゕゖ にしない)
    // ゝゞ ←→ ヽヾ の変換を行う

    func hiraganaToKatakana() -> String {
        let result = self.unicodeScalars.map { scalar -> UnicodeScalar in
            // if 0x3041 <= scalar.value && scalar.value <= 0x3096 { return  UnicodeScalar(scalar.value + 96)! }
            if 0x3041 <= scalar.value && scalar.value <= 0x3093 || scalar.value == 0x309D || scalar.value == 0x309E { return  UnicodeScalar(scalar.value + 96)! }
            else { return scalar }
        }
        return String(String.UnicodeScalarView(result))
    }

    func katakanaToHiragana() -> String {
        let result = self.unicodeScalars.map { scalar -> UnicodeScalar in
            // if 0x30A1 <= scalar.value && scalar.value <= 0x30F6 { return  UnicodeScalar(scalar.value - 96)! }
            if 0x30A1 <= scalar.value && scalar.value <= 0x30F3 || scalar.value == 0x30FD || scalar.value == 0x30FE { return  UnicodeScalar(scalar.value - 96)! }
            else { return scalar }
        }
        return String(String.UnicodeScalarView(result))
    }

    // other refs:
    // - 【Swift】ひらがな→カタカナ変換を(applyingTransformを使わずに)実装してみた
    // - https://zenn.dev/onepointfive/articles/6153aa5905942a
    // - 【Swift】CFStringTransformで文字の変換！ひらがな→カタカナや半角など
    // - https://appdev-room.com/swift-cfstringtransform
    // - [iOS|Swift3] ひらがな、カタカナ変換を文字列表で行いたい « きんくまデザイン
    // - http://www.kuma-de.com/blog/2017-05-18/7317
    // - Swift でひらがな／カタカナを変換する | クロジカ
    // - https://tech.kurojica.com/archives/11899/

    // yet other refs:
    // - 漢字をひらがな/カタカナに変換する #Swift - Qiita
    // - https://qiita.com/sgr-ksmt/items/cc8882aa80a59e5a8355
    // - iOSで半角から全角へ変換したり、ローマ字からひらがなに変換したりする - 酢ろぐ！
    // - https://blog.ch3cooh.jp/entry/20120619/1340100077
}

// MARK: - hankaku/zenkaku
extension String {
    // - 半角カナ - Wikipedia
    // - https://ja.wikipedia.org/wiki/%E5%8D%8A%E8%A7%92%E3%82%AB%E3%83%8A

    // ヮヰヱヵヶ ←→ ﾜﾟｲﾟｴﾟｶﾟｹﾟ の変換を行う
    // 単独の濁点・半濁点 ゛゜ は触らない (うまく処理できない)
    // static let HankakuZenkakuSpecialRules = ["ﾜﾟ":"ヮ", "ｲﾟ":"ヰ", "ｴﾟ":"ヱ", "ｶﾟ":"ヵ", "ｹﾟ":"ヶ", "\u{ff9e}":"゛", "\u{ff9f}":"゜"]
    static let HankakuZenkakuSpecialRules = ["ﾜﾟ":"ヮ", "ｲﾟ":"ヰ", "ｴﾟ":"ヱ", "ｶﾟ":"ヵ", "ｹﾟ":"ヶ"]

    func hankakuToZenkaku(/* asciiToZenkaku: Bool = true */) -> String {
        var ret = self
        for rule in String.HankakuZenkakuSpecialRules {
            ret = ret.replacingOccurrences(of: rule.key, with: rule.value)
        }
        ret = ret.applyingTransform(.fullwidthToHalfwidth, reverse: true) ?? ret
        // if !asciiToZenkaku { ret = ret.zenkakuToASCII() }
        return ret
    }

    func zenkakuToHankaku() -> String {
        var ret = self
        for rule in String.HankakuZenkakuSpecialRules {
            ret = ret.replacingOccurrences(of: rule.value, with: rule.key)
        }
        ret = ret.applyingTransform(.fullwidthToHalfwidth, reverse: false) ?? ret
        return ret
    }
}

// MARK: - hankaku ASCII
/*
extension String {
    static let zenkakuASCII = "　！＂＃＄％＆＇（）＊＋，－．／０１２３４５６７８９：；＜＝＞？＠ＡＢＣＤＥＦＧＨＩＪＫＬＭＮＯＰＱＲＳＴＵＶＷＸＹＺ［＼］＾＿｀ａｂｃｄｅｆｇｈｉｊｋｌｍｎｏｐｑｒｓｔｕｖｗｘｙｚ｛｜｝～".map { String($0) }

    func zenkakuToASCII() -> String {
        return self.map {
            let ch = String($0)
            if let index = String.zenkakuASCII.firstIndex(of: String($0)) { return String(UnicodeScalar(index + 0x20)!) }
            else { return ch }
        }.joined()
    }
}
 */

// MARK: - unique
// - 【Swift】Arrayからユニークな順序付きリストへの変換を超絶シンプルに書く - Qiita
// - https://qiita.com/ruwatana/items/7dbbb3a4a28f63aec901
extension Array where Element: Hashable {
    func unique() -> [Element] {
        return NSOrderedSet(array: self).array as! [Element]
    }

    mutating func insertUnique(_ newElement: Element) {
        insert(newElement, at: 0)
        self = unique()
    }
}

// MARK: - Application Support directory

func getApplicationSupportDirectory() -> URL? {
    let fileManager = FileManager.default
    //
    guard let bundleName = Bundle.main.object(forInfoDictionaryKey: "CFBundleName") as? String else { return nil }
    //
    do {
        let appSupportURL = try fileManager.url(for: .applicationSupportDirectory, in: .userDomainMask, appropriateFor: nil, create: true)
        let appSpecificSupportURL = appSupportURL.appendingPathComponent(bundleName)
        if !fileManager.fileExists(atPath: appSpecificSupportURL.path) {
            try fileManager.createDirectory(at: appSpecificSupportURL, withIntermediateDirectories: true, attributes: nil)
        }
        return appSpecificSupportURL
    } catch {
        print("Error getting or creating Application Support directory: \(error.localizedDescription)")
        return nil
    }
}

// MARK: - NSView
// WINDOW
// - AutoLayoutで使えそうなUIViewのConstraintsExtension #Swift - Qiita
// - https://qiita.com/di_th_hm_ms/items/9262d0fb73441772d581
extension NSView {
    func anchor(top: NSLayoutYAxisAnchor? = nil,
                left: NSLayoutXAxisAnchor? = nil,
                bottom: NSLayoutYAxisAnchor? = nil,
                right: NSLayoutXAxisAnchor? = nil,
                paddingTop: CGFloat = 0,
                paddingLeft: CGFloat = 0,
                paddingBottom: CGFloat = 0,
                paddingRight: CGFloat = 0,
                width: CGFloat? = nil,
                height: CGFloat? = nil) {
        translatesAutoresizingMaskIntoConstraints = false
        if let top = top { topAnchor.constraint(equalTo: top, constant: paddingTop).isActive = true }
        if let left = left { leftAnchor.constraint(equalTo: left, constant: paddingLeft).isActive = true }
        if let bottom = bottom { bottomAnchor.constraint(equalTo: bottom, constant: -paddingBottom).isActive = true }
        if let right = right { rightAnchor.constraint(equalTo: right, constant: -paddingRight).isActive = true }
        if let width = width { widthAnchor.constraint(equalToConstant: width).isActive = true }
        if let height = height { heightAnchor.constraint(equalToConstant: height).isActive = true }
    }

    /* */

    func center(inView view: NSView, yConstant: CGFloat? = 0) {
        translatesAutoresizingMaskIntoConstraints = false
        centerXAnchor.constraint(equalTo: view.centerXAnchor).isActive = true
        centerYAnchor.constraint(equalTo: view.centerYAnchor, constant: yConstant!).isActive = true
    }

    func centerX(inView view: NSView, topAnchor: NSLayoutYAxisAnchor? = nil, paddingTop: CGFloat? = 0) {
        translatesAutoresizingMaskIntoConstraints = false
        centerXAnchor.constraint(equalTo: view.centerXAnchor).isActive = true
        if let topAnchor = topAnchor { self.topAnchor.constraint(equalTo: topAnchor, constant: paddingTop!).isActive = true }
    }

    func centerY(inView view: NSView, leftAnchor: NSLayoutXAxisAnchor? = nil, paddingLeft: CGFloat? = nil, constant: CGFloat? = 0) {
        translatesAutoresizingMaskIntoConstraints = false
        centerYAnchor.constraint(equalTo: view.centerYAnchor, constant: constant!).isActive = true
        if let leftAnchor = leftAnchor, let paddingLeft = paddingLeft { self.leftAnchor.constraint(equalTo: leftAnchor, constant: paddingLeft).isActive = true }
    }

    func setDimensions(width: CGFloat, height: CGFloat) {
        translatesAutoresizingMaskIntoConstraints = false
        widthAnchor.constraint(equalToConstant: width).isActive = true
        heightAnchor.constraint(equalToConstant: height).isActive = true
    }

    func addConstraintsToFillView(_ view: NSView) {
        translatesAutoresizingMaskIntoConstraints = false
        anchor(top: topAnchor, left: view.leftAnchor, bottom: bottomAnchor, right: view.rightAnchor)
    }
}
// /WINDOW

// MARK: - config panel
// WINDOW
extension InputController {
    func makeConfigPanel() -> NSPanel {
        let viewController = NSViewController()
        viewController.view = NSView(frame: NSRect(x: 0, y: 0, width: 320, height: 240))
        //
        let panel = NSPanel(contentRect: NSMakeRect(0, 0, 320, 240), styleMask: [.titled, .closable, .miniaturizable, .resizable], backing: .buffered, defer: false)
        //
        panel.becomesKeyOnlyIfNeeded = false
        panel.hidesOnDeactivate = false
        // panel.isFloatingPanel = true
        panel.isFloatingPanel = false
        panel.level = .floating
        //
        panel.isReleasedWhenClosed = false
        panel.title = "macWind"
        panel.center()
        panel.contentViewController = viewController
        //
        resetConfigPanel(self)
        //
        let romanRulesButton = NSButton(title: "Load", target: self, action: #selector(romanRulesFileButton(_:)))
        let dicButton = NSButton(title: "Load", target: self, action: #selector(dicFileButton(_:)))
        let openAppSupportButton = NSButton(title: "Open Config Folder", target: self, action: #selector(openAppSupport(_:)))
        let resetButton = NSButton(title: "Reset", target: self, action: #selector(resetConfigPanel(_:)))
        // let killHUPButton = NSButton(title: "kill -HUP", target: self, action: #selector(killHUP(_:)))
        let restartOnDeactivateCheckbox = NSButton(checkboxWithTitle: "Restart on Deactivate", target: self, action: #selector(restartOnDeactivateCheckboxToggled(_:)))
        let closeButton = NSButton(title: "Close", target: self, action: #selector(closeConfigPanel(_:)))
        //
        guard let view = panel.contentView else { return panel }
        //
        view.addSubview(dicPopUpButton)
        dicPopUpButton.sizeToFit()
        //
        view.addSubview(romanRulesPopUpButton)
        romanRulesPopUpButton.sizeToFit()
        //
        view.addSubview(dicButton)
        dicButton.sizeToFit()
        //
        view.addSubview(romanRulesButton)
        romanRulesButton.sizeToFit()
        //
        view.addSubview(openAppSupportButton)
        openAppSupportButton.sizeToFit()
        //
        view.addSubview(resetButton)
        resetButton.sizeToFit()
        //
        // view.addSubview(killHUPButton)
        // killHUPButton.sizeToFit()
        //
        view.addSubview(restartOnDeactivateCheckbox)
        restartOnDeactivateCheckbox.sizeToFit()
        //
        view.addSubview(closeButton)
        closeButton.sizeToFit()
        //
        let padding = 8.0
        let padding2 = padding * 2
        dicPopUpButton.anchor(top: view.topAnchor, left: view.leftAnchor, paddingTop: padding2, paddingLeft: padding2)
        dicButton.anchor(top: dicPopUpButton.topAnchor, left: dicPopUpButton.rightAnchor, right: view.rightAnchor, paddingLeft: padding, paddingRight: padding2, width: dicButton.frame.size.width)
        //
        romanRulesPopUpButton.anchor(top: dicPopUpButton.bottomAnchor, left: dicPopUpButton.leftAnchor, paddingTop: padding)
        romanRulesButton.anchor(top: romanRulesPopUpButton.topAnchor, left: romanRulesPopUpButton.rightAnchor, right: view.rightAnchor, paddingLeft: padding, paddingRight: padding2, width: romanRulesButton.frame.size.width)
        //
        resetButton.anchor(top: romanRulesButton.bottomAnchor, right: view.rightAnchor, paddingTop: padding, paddingRight: padding2, width: resetButton.frame.size.width)
        //
        openAppSupportButton.anchor(top: resetButton.bottomAnchor, left: view.leftAnchor, paddingTop: padding2, paddingLeft: padding2, width: openAppSupportButton.frame.size.width)
        //
        // killHUPButton.anchor(top: openAppSupportButton.bottomAnchor, right: view.rightAnchor, paddingTop: padding, paddingRight: padding2, width: killHUPButton.frame.size.width)
        //
        restartOnDeactivateCheckbox.anchor(top: openAppSupportButton.bottomAnchor, left: view.leftAnchor, paddingTop: padding, paddingLeft: padding2, width: restartOnDeactivateCheckbox.frame.size.width)
        //
        closeButton.anchor(top: restartOnDeactivateCheckbox.bottomAnchor, right: view.rightAnchor, paddingTop: padding2, paddingRight: padding2, width: closeButton.frame.size.width)
        //
        panel.orderOut(nil)
        //
        return panel
    }

    @objc func closeConfigPanel(_ sender: Any) {
        configPanel?.orderOut(sender)
    }

    @objc func resetConfigPanel(_ sender: Any) {
        guard let appSupportURL = getApplicationSupportDirectory() else { return }
        var romanRulesFiles: [String] = []
        var dicFiles: [String] = []
        do {
            var paths = try FileManager.default.contentsOfDirectory(atPath: appSupportURL.path)
            if #available(macOS 12.0, *) {
                paths = paths.sorted(using: .localizedStandard)
            } else {
                // Fallback on earlier versions
                paths = paths.sorted()
            }
            romanRulesFiles = paths.filter { $0.contains("roman_rules") && $0.hasSuffix(".txt") }
            dicFiles = paths.filter { $0.contains("sms_utf8") && $0.hasSuffix(".txt") }
        } catch { }
        //
        romanRulesPopUpButton.menu?.removeAllItems()
        dicPopUpButton.menu?.removeAllItems()
        //
        romanRulesPopUpButton.addItem(withTitle: builtinName)
        romanRulesPopUpButton.addItems(withTitles: romanRulesFiles)
        romanRulesPopUpButton.selectItem(withTitle: romanRulesFilename ?? builtinName)
        //
        dicPopUpButton.addItem(withTitle: builtinName)
        dicPopUpButton.addItems(withTitles: dicFiles)
        dicPopUpButton.selectItem(withTitle: dicFilename ?? builtinName)
    }

    @objc func toggleConfigPanel(_ sender: Any) {
        if configPanel == nil { configPanel = makeConfigPanel() }
        guard let panel = configPanel else { return }
        if panel.isVisible { panel.orderOut(nil) }
        else { panel.makeKeyAndOrderFront(nil) }
    }

    @objc func romanRulesFileButton(_ sender: Any) {
        guard let filename = romanRulesPopUpButton.titleOfSelectedItem else { return }
        loadRomanRules(filename: filename)
        // Log(romanRulesFilename ?? "nil")
    }

    @objc func dicFileButton(_ sender: Any) {
        guard let filename = dicPopUpButton.titleOfSelectedItem else { return }
        loadDic(filename: filename)
        // Log(dicFilename ?? "nil")
    }

    @objc func restartOnDeactivateCheckboxToggled(_ sender: Any) {
        restartOnDeactivate.toggle()
        if let checkbox = sender as? NSButton { checkbox.state = restartOnDeactivate ? .on : .off }
    }
}
// /WINDOW
