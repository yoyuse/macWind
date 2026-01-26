//
//  InputController.swift
//  macWind
//
//  Created by YUSE Yosihiro on 26/01/24.
//

import Cocoa
import InputMethodKit

func Log(_ string: String) { NSLog("■ %@", string) }

@objc(InputController)
class InputController: IMKInputController {
    /*
    var dict: [String:String] = [
        // // XXX: Emacs の quail/japanese.el 由来のルール
        "a":"あ",  "i":"い",  "u":"う",  "e":"え",  "o":"お",
        "ka":"か", "ki":"き", "ku":"く", "ke":"け", "ko":"こ",
        "sa":"さ", "si":"し", "su":"す", "se":"せ", "so":"そ",
        "ta":"た", "ti":"ち", "tu":"つ", "te":"て", "to":"と",
        "na":"な", "ni":"に", "nu":"ぬ", "ne":"ね", "no":"の",
        "ha":"は", "hi":"ひ", "hu":"ふ", "he":"へ", "ho":"ほ",
        "ma":"ま", "mi":"み", "mu":"む", "me":"め", "mo":"も",
        "ya":"や",            "yu":"ゆ",            "yo":"よ",
        "ra":"ら", "ri":"り", "ru":"る", "re":"れ", "ro":"ろ",
        "la":"ら", "li":"り", "lu":"る", "le":"れ", "lo":"ろ",
        "wa":"わ", "wi":"ゐ", "wu":"う", "we":"ゑ", "wo":"を",
        "n'":"ん",
        "ga":"が", "gi":"ぎ", "gu":"ぐ", "ge":"げ", "go":"ご",
        "za":"ざ", "zi":"じ", "zu":"ず", "ze":"ぜ", "zo":"ぞ",
        "da":"だ", "di":"ぢ", "du":"づ", "de":"で", "do":"ど",
        "ba":"ば", "bi":"び", "bu":"ぶ", "be":"べ", "bo":"ぼ",
        "pa":"ぱ", "pi":"ぴ", "pu":"ぷ", "pe":"ぺ", "po":"ぽ",
        //
        "kya":"きゃ", "kyu":"きゅ", "kye":"きぇ", "kyo":"きょ",
        "sya":"しゃ", "syu":"しゅ", "sye":"しぇ", "syo":"しょ",
        "sha":"しゃ", "shu":"しゅ", "she":"しぇ", "sho":"しょ",
        "cha":"ちゃ", "chu":"ちゅ", "che":"ちぇ", "cho":"ちょ",
        "tya":"ちゃ", "tyu":"ちゅ", "tye":"ちぇ", "tyo":"ちょ",
        "nya":"にゃ", "nyu":"にゅ", "nye":"にぇ", "nyo":"にょ",
        "hya":"ひゃ", "hyu":"ひゅ", "hye":"ひぇ", "hyo":"ひょ",
        "mya":"みゃ", "myu":"みゅ", "mye":"みぇ", "myo":"みょ",
        "rya":"りゃ", "ryu":"りゅ", "rye":"りぇ", "ryo":"りょ",
        "lya":"りゃ", "lyu":"りゅ", "lye":"りぇ", "lyo":"りょ",
        "gya":"ぎゃ", "gyu":"ぎゅ", "gye":"ぎぇ", "gyo":"ぎょ",
        "zya":"じゃ", "zyu":"じゅ", "zye":"じぇ", "zyo":"じょ",
        "jya":"じゃ", "jyu":"じゅ", "jye":"じぇ", "jyo":"じょ",
        "ja":"じゃ",  "ju":"じゅ",  "je":"じぇ",  "jo":"じょ",
        "bya":"びゃ", "byu":"びゅ", "bye":"びぇ", "byo":"びょ",
        "pya":"ぴゃ", "pyu":"ぴゅ", "pye":"ぴぇ", "pyo":"ぴょ",
        //
        "kwa":"くゎ", "kwi":"くぃ", "kwe":"くぇ", "kwo":"くぉ",
        "tsa":"つぁ", "tsi":"つぃ", "tse":"つぇ", "tso":"つぉ",
        "fa":"ふぁ",  "fi":"ふぃ",  "fe":"ふぇ",  "fo":"ふぉ",
        "gwa":"ぐゎ", "gwi":"ぐぃ", "gwe":"ぐぇ", "gwo":"ぐぉ",
        //
        "dyi":"でぃ", "dyu":"どぅ", "dye":"でぇ", "dyo":"どぉ",
        "xwi":"うぃ",               "xwe":"うぇ", "xwo":"うぉ",
        //
        "shi":"し", "tyi":"てぃ", "chi":"ち", "tsu":"つ", "ji":"じ",
        "fu":"ふ",
        "ye":"いぇ",
        //
        "va":"ヴぁ", "vi":"ヴぃ", "vu":"ヴ", "ve":"ヴぇ", "vo":"ヴぉ",
        //
        "xa":"ぁ",  "xi":"ぃ",  "xu":"ぅ",  "xe":"ぇ",  "xo":"ぉ",
        "xtu":"っ", "xya":"ゃ", "xyu":"ゅ", "xyo":"ょ", "xwa":"ゎ",
        "xka":"ヵ", "xke":"ヶ",
        //
        // "n":"ん",
        // "bb":"っb", "cc":"っc", "dd":"っd", "ff":"っf", "gg":"っg",
        // "hh":"っh", "jj":"っj", "kk":"っk", "ll":"っl", "mm":"っm",
        // "pp":"っp", "qq":"っq", "rr":"っr", "ss":"っs", "tt":"っt",
        // "vv":"っv", "ww":"っw", "xx":"っx", "yy":"っy", "zz":"っz",
        "n":"ん",
        "b":"っ", "c":"っ", "d":"っ", "f":"っ", "g":"っ",
        "h":"っ", "j":"っ", "k":"っ", "l":"っ", "m":"ん",
        "p":"っ", "q":"っ", "r":"っ", "s":"っ", "t":"っ",
        "v":"っ", "w":"っ", "x":"っ", "y":"っ", "z":"っ",
        //
        "-":"ー", "[":"「", "]":"」", ".":"。", ",":"、",
        //
        // スラッシュ → 中黒
        "/":"・",
    ]
     */
    //
    var romanRules: [String:String] = [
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
        "[":"｢", "]":"｣",
        // ":":":"
        // 追加のルール
        "xb":"\u{ff9e}", // 半角の濁点
        "xp":"\u{ff9f}", // 半角の半濁点
    ]
    // var punctRules: [String:String] = [".":"。", ",":"、", "/":"・"]
    var punctRules: [String:String] = [".":"｡", ",":"､", "/":"･"]
    //
    var romanPattern: NSRegularExpression?
    var printable: CharacterSet
    var roman: String = "" { didSet { autoPreview() } }
    var yomi: String = ""
    var kana: String = ""
    var kanji: String = "" // XXX ???
    var filters: [[String?]] = []
    // client
    var currentClient: IMKTextInput?
    // eisu mode
    var eisuMode: Bool = false {
        didSet { if let client = currentClient { showMode(client) } }
    }
    var optKanaPreview: Bool = false { didSet { autoPreview() } }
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
    // //
    var keys = "1234567890qwertyuiopasdfghjkl;zxcvbnm,./".map { $0 }
    var dic: [String:[[String?]]] = [:]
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

    // MARK: - init
    override init!(server: IMKServer!, delegate: Any!, client inputClient: Any!) {
        printable = CharacterSet.alphanumerics.union(CharacterSet.punctuationCharacters).union(.symbols) // XXX
        //
        super.init(server: server, delegate: delegate, client: inputClient)
        //
        // romanPattern = makeRomanPattern(rules: dict)
        romanPattern = makeRomanPattern(rules: romanRules)
        //
        // options
        UserDefaults.standard.register(defaults: ["optKanaPreview": false])
        optKanaPreview = UserDefaults.standard.bool(forKey: "optKanaPreview")
        // direct mode
        if let textInput = inputClient as? IMKTextInput {
            bundleIdentifier = textInput.bundleIdentifier()
        }
        // dic
        if let dic = Cache.shared.object(forKey: "dic" as AnyObject) { self.dic = dic as! [String:[[String?]]] }
        else {
            guard let builtinDic = Bundle.main.path(forResource: "sms_utf8", ofType: "txt") else { return }
            readDic(builtinDic)
            Cache.shared.setObject(dic as AnyObject, forKey: "dic" as AnyObject)
        }
    }

    // MARK: - dic
    func readDic(_ path: String) {
        do {
            let nsPattern = try NSRegularExpression(pattern: "(  |[^ ])((.|\n)*)")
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
                    var str = page
                    while let match = nsPattern.firstMatch(in: str, range: NSRange(location: 0, length: str.count)) {
                        let nsPage = str as NSString
                        let ch = nsPage.substring(with: match.range(at: 1))
                        ret.append(ch == "  " ? nil : ch)
                        str = nsPage.substring(with: match.range(at: 2))
                    }
                    return ret
                }
            }
        } catch let error { NSLog("%@", error.localizedDescription) }
    }

    func lookPages(_ yomi: String) -> [[String?]]? {
        let pages = dic[yomi]
        return pages
    }

    func showVK() {
        guard let page = page else {
            // HelperController.shared.hideHelper()
            autoPreview()
            //
            return
        }
        guard let client = currentClient else { return }
        let info = "\(pageNo + 1)/\(pages!.count)"
        showVKB(client, state: page, info: info)
    }

    // MARK: - romanToKana
    func makeRomanPattern(rules: [String:String]) -> NSRegularExpression? {
        let sorted = rules.sorted { $1.key.count < $0.key.count } .map { $0.key }
        let pattern = sorted.map { NSRegularExpression.escapedPattern(for: $0) } .joined(separator: "|")
        // return try? NSRegularExpression(pattern: "(.*?)(\(pattern))(.*)$")
        return try? NSRegularExpression(pattern: "(.*?)(\(pattern))(.*)$", options: .caseInsensitive)
    }

    /*
    func romanToKana(_ romanString: String) -> (String, String) {
        var roman = romanString
        guard let regex = romanPattern else { return ("", roman) }
        var ret = ""
        while let match = regex.firstMatch(in: roman, range: NSRange(location: 0, length: roman.count)) {
            let nsRoman = roman as NSString
            let noKana = nsRoman.substring(with: match.range(at: 1))
            let kana = dict[nsRoman.substring(with: match.range(at: 2))]!
            ret += noKana + kana // XXX
            roman = nsRoman.substring(with: match.range(at: 3))
        }
        return (ret, roman)
    }
     */

    func romanToKana(_ string: String) -> String {
        var ret = romanToYomi(string)
        for rule in punctRules { ret = ret.replacingOccurrences(of: rule.key, with: rule.value) }
        return ret
    }

    func romanToYomi(_ romanString: String) -> String {
        var roman = romanString
        guard let regex = romanPattern else { return roman }
        var ret = ""
        while let match = regex.firstMatch(in: roman, range: NSRange(location: 0, length: roman.count)) {
            let nsRoman = roman as NSString
            let noKana = nsRoman.substring(with: match.range(at: 1))
            // let kana = romanRules[nsRoman.substring(with: match.range(at: 2))]!
            let kana = romanRules[(nsRoman.substring(with: match.range(at: 2)) as String).lowercased()]!
            ret += noKana + kana // XXX
            roman = nsRoman.substring(with: match.range(at: 3))
        }
        return ret + roman
    }

    // MARK: - menu
    override func menu() -> NSMenu! {
        let menu = NSMenu(title: "macWind")
        var menuItem: NSMenuItem
        // version
        menu.addItem(withTitle: "Version " + versionString(), action: nil, keyEquivalent: "")
        // eisu mode
        menuItem = NSMenuItem(title: "Eisu Mode", action: #selector(toggleEisuMode(_:)), keyEquivalent: "")
        menu.addItem(menuItem)
        menuItem.state = eisuMode ? .on : .off
        // kana preview
        menuItem = NSMenuItem(title: "Kana Preview", action: #selector(toggleKanaPreview(_:)), keyEquivalent: "")
        menu.addItem(menuItem)
        menuItem.state = optKanaPreview ? .on : .off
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

    // version string
    private func versionString() -> String {
        let version: String? = Bundle.main.object(forInfoDictionaryKey: "CFBundleShortVersionString") as? String
        let build: String? = Bundle.main.object(forInfoDictionaryKey: "CFBundleVersion") as? String
        return "\(version ?? "unknown") (\(build ?? "unknown"))"
    }

    // eisu mode
    @objc func toggleEisuMode(_ sender: Any) {
        eisuMode.toggle()
    }

    // kana preview
    @objc func toggleKanaPreview(_ sender: Any) {
        optKanaPreview.toggle()
        UserDefaults.standard.set(optKanaPreview, forKey: "optKanaPreview")
    }

    // direct mode
    @objc func toggleDirectMode(_ sender: Any) {
        directMode.toggle()
    }

    // MARK: - handle input
    // handle
    override func handle(_ event: NSEvent!, client sender: Any!) -> Bool {
        // direct mode
        if directMode {
            switch Int(event.keyCode) {
            case kVK_JIS_Eisu, kVK_JIS_Kana: return true
            default: break
            }
            return false
        }
        //
        guard let client = sender as? IMKTextInput else { return false }
        guard let string = event.characters else { return false }
        guard let kee = KeyEventExpression(event).stringValue else { return false }
        //
        let flags = event.modifierFlags
        //
        switch kee {
        case "eisu":
            if isEmpty { eisuMode = true; return true }
            hiragana(client: client)
            commitComposition(client: client)
            showVK()
            return true
        case "kana":
            if isEmpty { eisuMode = false; return true }
            katakana(client: client)
            commitComposition(client: client)
            showVK()
            return true
        case "space":
            if eisuMode { return false }
            if isEmpty { return false }
            if converting {
                pageNo = (pageNo + 1) % pages!.count
                showVK()
                return true
            }
            /*
            let (kana, remainder) = romanToKana(roman)
            kanji = (kana + remainder).hiraganaToKatakana().zenkakuToHankaku() // YYY: 句読点をピリオドコンマに直すなどの必要
            pages = lookPages(kanji)
            pageNo = 0
             */
            // let (kana, remainder) = romanToKana(roman)
            // kanji = (kana + remainder).hiraganaToKatakana().zenkakuToHankaku() // YYY: 句読点をピリオドコンマに直すなどの必要
            yomi = romanToYomi(roman)
            // kanji = yomi
            // var yomis = kanji.components(separatedBy: ":")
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
                    // let page = self.pages!.last!
                    if (self.pages!.last!.filter { $0 != nil }.count) == 0 {
                        self.pages!.removeLast()
                    } else { break }
                }
                //
                if pages.count == 0 {
                    self.pages = nil
                    showVK()
                    return true
                }
                pageNo = 0
            }
            /* */
            showVK()
            return true
        case "S-space":
            if eisuMode { return false }
            if isEmpty { return false } // YYY: 全角空白入力にする?
            if kanji.isEmpty {
                roman += " "
                showPreedit(client: client)
            } else { commitComposition(client: client) }
            showVK()
            return true // XXX ???
        case "delete", "C-h":
            if eisuMode { return false }
            if isEmpty { return false }
            if converting {
                if pageNo == 0 { pages = nil }
                else { pageNo -= 1 }
                kanji = ""
                kana = ""
                showPreedit(client: client)
                showVK()
                return true
            }
            deleteBackward(client: client)
            showVK()
            return true
        case "return", "C-m", "C-t":
            if eisuMode { return false }
            if isEmpty { return false }
            // kanji = ""; kana = ""
            commitComposition(client: client)
            showVK()
            return true
        case "escape", "C-g":
            if eisuMode { return false }
            if isEmpty { return false }
            if converting {
                pages = nil
                kanji = ""
                kana = ""
                showPreedit(client: client)
                showVK()
                return true
            }
            kanji = ""; kana = ""
            setPreedit(string: "")
            showPreedit(client: client)
            showVK()
            return true
        case "C-u":
            if eisuMode { return false }
            if isEmpty { return false }
            hiragana(client: client)
            commitComposition(client: client)
            showVK()
            return true
        case "C-i":
            if eisuMode { return false }
            if isEmpty { return false }
            katakana(client: client)
            commitComposition(client: client)
            showVK()
            return true
        case "S-return", "C-o":
            if eisuMode { return false }
            if isEmpty { return false }
            // let (kana, remainder) = romanToKana(roman)
            // kanji = (kana + remainder).hiraganaToKatakana().zenkakuToHankaku()
            kanji = romanToKana(roman)
            commitComposition(client: client)
            showVK()
            return true
        case "tab", "C-p":
            if eisuMode { return false }
            if isEmpty { return false }
            kanji = roman.hankakuToZenkaku()
            commitComposition(client: client)
            showVK()
            return true
        case "C-eisu", "S-eisu": // XXX
            // kana preview
            toggleKanaPreview(self)
            return true
        default: break
        }
        //
        if eisuMode { return false }
        //
        if flags.contains(.control) || flags.contains(.command) {
            commitComposition(client: client)
            return false
        }
        //
        // 非印字文字 (矢印キーなど)
        if !printable.contains(string.unicodeScalars.first!) {
            commitComposition(client: client)
            return false
        }
        //
        if string == ":" && converting {
            let _ = receive(string: string, client: client)
            kanji = ""; kana = ""
            showPreedit(client: client)
            pages = nil
            showVK()
            return true
        }
        //
        // guard kee.count == 1 else { return false }
        // let index = keys.firstIndex(of: kee.last!)
        let index = keys.firstIndex(of: string.first!)
        if let index = index, converting, 0 <= index && index < page!.count {
            if let ch = page![index] {
                kanji = ch
                commitComposition(client: client)
                showVK()
                return true
            }
            return true
        }
        //
        if !kanji.isEmpty { commitComposition(client: client) } // XXX: ???
        if receive(string: string, client: client) {
            commitComposition(client: client)
            return false
        }
        //
        showPreedit(client: client)
        return true
    }
}

// MARK: - buffer of input controller
private extension InputController {
    // buffer state
    var isEmpty: Bool { get { return roman.isEmpty } }

    // receive key input as string
    // @discardableResult
    func receive(string: String, client: IMKTextInput) -> Bool {
        // let remainder = romanToKana(roman + string).1
        // 大文字・記号など
        // if !remainder.isEmpty && !startingCharset.contains(remainder.unicodeScalars.first!) { return true }
        roman += string
        //
        /*
        if optAutoConvert {
            let (kana, remainder) = romanToKana(roman)
            self.kana = kana + remainder
            // 大文字・記号など
            // if !remainder.isEmpty && !endingCharset.contains(remainder.unicodeScalars.first!) { return true }
            convert(client: client)
        }
         */
        //
        return false
    }

    func hiragana(client: IMKTextInput) {
        // let (kana, remainder) = romanToKana(roman)
        /*
        if let hiragana = (kana + remainder).applyingTransform(.hiraganaToKatakana, reverse: true) { kanji = hiragana }
        // ↑ これだと「もーど」が「もおど」になる
         */
        // kanji = (kana + remainder).katakanaToHiragana()
        kanji = romanToKana(roman).hankakuToZenkaku().katakanaToHiragana()
        // kanji = kana + remainder
    }

    func katakana(client: IMKTextInput) {
        // let (kana, remainder) = romanToKana(roman)
        // kanji = (kana + remainder).hiraganaToKatakana()
        kanji = romanToKana(roman).hankakuToZenkaku()
    }

    /*
    func hiraganaKatakana(client: IMKTextInput) {
        if NSPredicate(format: "SELF MATCHES %@", #"[\p{Katakana}ー・]+"#).evaluate(with: kanji) {
            kanji = kanji.katakanaToHiragana()
        } else if NSPredicate(format: "SELF MATCHES %@", #"[\p{Hiragana}ー・]+"#).evaluate(with: kanji) {
            kanji = kanji.hiraganaToKatakana()
        } else if NSPredicate(format: "SELF MATCHES %@", #".*[^\p{Hiragana}\p{Katakana}ー・].*"#).evaluate(with: kanji) {
            kanji = kana
        }
    }
     */

    // commit when conversion done
    func commitComposition(client: IMKTextInput, replacementRange: NSRange = NSMakeRange(NSNotFound, NSNotFound)) {
        let s = !kanji.isEmpty ? kanji : !kana.isEmpty ? kana : roman
    /*
    func commitComposition(client: IMKTextInput, replacementRange: NSRange = NSMakeRange(NSNotFound, NSNotFound), withMarkedText: Bool = false) {
        let s = withMarkedText && !markedText.isEmpty ? markedText : !kanji.isEmpty ? kanji : !kana.isEmpty ? kana : roman
     */
        if !s.isEmpty {
            client.insertText(s, replacementRange: replacementRange)
            roman = ""
            kana = ""
            kanji = ""
            // markedText = ""
        }
        showPreedit(client: client)
        // //
        pages = nil
    }

    // backspace
    func deleteBackward(client: IMKTextInput) {
        // candidates?.hide()
        let _ = roman.popLast()
        kanji = ""; kana = ""
        showPreedit(client: client)
    }

    // transpose 2 chars before cursor
    func transpose(client: IMKTextInput) {
        if 1 < roman.count {
            let s2 = String(roman.popLast()!)
            let s1 = String(roman.popLast()!)
            roman += s2 + s1
        }
        showPreedit(client: client)
    }

    // get buffer content
    func getPreedit() -> String {
        return roman
    }

    // set buffer content
    func setPreedit(string: String, remainder: String = "") {
        roman = string
    }

    // show buffer content
    func showPreedit(client: IMKTextInput, replacementRange: NSRange = NSMakeRange(NSNotFound, NSNotFound)) {
        let text = getPreedit()
        client.setMarkedText(text, selectionRange: NSMakeRange(0, text.count), replacementRange: replacementRange)
        // markedText = text
    }

    func showPreedit(client: IMKTextInput, text: String, replacementRange: NSRange = NSMakeRange(NSNotFound, NSNotFound)) {
        client.setMarkedText(text, selectionRange: NSMakeRange(0, text.count), replacementRange: replacementRange)
        // markedText = text
    }
}

// MARK: - mode of input controller
extension InputController {
    // show mode tips when activated
    override func activateServer(_ sender: Any!) {
        guard let client = sender as? IMKTextInput else { currentClient = nil; return }
        currentClient = client
        showMode(client)
    }

    // show mode tips near cursor
    func showMode(_ client: IMKTextInput) {
        var cursorRect: NSRect = .init()
        let _ = client.attributes(forCharacterIndex: 0, lineHeightRectangle: &cursorRect)
        let image = directMode ? "mode-direct" : bundleIdentifier != nil ? (eisuMode ? "mode-eisu" : "mode-kana") : (eisuMode ? "mode-unknown-eisu" : "mode-unknown-kana")
        HelperController.shared.showHelper(cursorRect: cursorRect, image: NSImage(named: image)!)
    }

    // kana preview
    func showPreview(_ client: IMKTextInput, string: String) {
        var cursorRect: NSRect = .init()
        let _ = client.attributes(forCharacterIndex: 0, lineHeightRectangle: &cursorRect)
        HelperController.shared.showHelper(cursorRect: cursorRect, string: string)
    }

    func hidePreview() {
        HelperController.shared.hideHelper()
    }

    func autoPreview() {
        // let (kana, remainder) = romanToKana(roman)
        // let yomi = romanToYomi(roman)
        let yomi = romanToKana(roman)
        if let client = currentClient, optKanaPreview {
            // let preview: String = kana + remainder
            let preview: String = yomi.hankakuToZenkaku().katakanaToHiragana()
            // if preview.isEmpty || candidatesMode { hidePreview() }
            if preview.isEmpty || converting { hidePreview() } // XXX ???
            else { showPreview(client, string: preview) }
        } else { hidePreview() }
    }

    // //
    func showVKB(_ client: IMKTextInput, state: Any, info: String = "") {
        var cursorRect: NSRect = .init()
        let _ = client.attributes(forCharacterIndex: 0, lineHeightRectangle: &cursorRect)
        HelperController.shared.showHelper(cursorRect: cursorRect, state: state, info: info)
    }
}

// MARK: - reconvert
/*
extension InputController {
    // func revert(client: IMKTextInput) -> Bool {
    func revert(client: IMKTextInput, num: Int? = nil) -> Bool {
        // get string
        // var range = client.selectedRange()
        // if range.length == 0 { range = NSMakeRange(0, range.location) }
        // let range = client.selectedRange()
        // if range.length == 0 { return false } // XXX
        var range = client.selectedRange()
        if range.length == 0, let num = num { range = NSMakeRange(range.location - num, num) }
        //
        var actualRange = range
        let string = client.string(from: range, actualRange: &actualRange)
        guard let roman = string, !roman.isEmpty else { return false }
        setPreedit(string: roman)
        showPreedit(client: client, replacementRange: actualRange)
        return true
    }
}
 */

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
    // static let HankakuSpecial = "ﾜﾟ/ｲﾟ/ｴﾟ/ｶﾟ/ｹﾟ/ﾞ/ﾟ".components(separatedBy: "/")
    // static let ZenkakuSpecial = "ヮ/ヰ/ヱ/ヵ/ヶ/゛/゜".components(separatedBy: "/")
    static let HankakuSpecial = "ﾜﾟ ｲﾟ ｴﾟ ｶﾟ ｹﾟ".components(separatedBy: " ")
    static let ZenkakuSpecial = "ヮ ヰ ヱ ヵ ヶ".components(separatedBy: " ")

    func hankakuToZenkaku() -> String {
        var ret = self
        for i in 0..<String.HankakuSpecial.count {
            ret = ret.replacingOccurrences(of: String.HankakuSpecial[i], with: String.ZenkakuSpecial[i])
        }
        ret = ret.applyingTransform(.fullwidthToHalfwidth, reverse: true) ?? ret
        return ret
    }

    func zenkakuToHankaku() -> String {
        var ret = self
        for i in 0..<String.ZenkakuSpecial.count {
            ret = ret.replacingOccurrences(of: String.ZenkakuSpecial[i], with: String.HankakuSpecial[i])
        }
        ret = ret.applyingTransform(.fullwidthToHalfwidth, reverse: false) ?? ret
        return ret
    }
}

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
