#!/usr/bin/env swift
import AppKit
import Foundation

// Deterministic review renderer for AHC-7 high-fidelity v0.5.
// Production implementation intent is native SwiftUI. Raster text is not authoritative copy.

let package = URL(fileURLWithPath: FileManager.default.currentDirectoryPath)
    .appendingPathComponent("docs/design/AHC-7/high-fidelity-v0.5")
let renderRoot = package.appendingPathComponent("renders")
let canvas = NSSize(width: 860, height: 1864)
let scale: CGFloat = 2

enum Appearance: String, CaseIterable { case light, dark }
enum Locale: String, CaseIterable { case en, zhHant = "zh-Hant" }

struct Palette {
    let bg, surface, elevated, text, secondary, tertiary, accent, accentSoft, border, caution, danger, scrim: NSColor
    static func make(_ mode: Appearance) -> Palette {
        if mode == .dark {
            return Palette(
                bg: NSColor(calibratedRed: 0.035, green: 0.055, blue: 0.075, alpha: 1),
                surface: NSColor(calibratedRed: 0.075, green: 0.10, blue: 0.125, alpha: 0.96),
                elevated: NSColor(calibratedRed: 0.11, green: 0.14, blue: 0.17, alpha: 1),
                text: NSColor(calibratedWhite: 0.97, alpha: 1), secondary: NSColor(calibratedWhite: 0.72, alpha: 1),
                tertiary: NSColor(calibratedWhite: 0.52, alpha: 1),
                accent: NSColor(calibratedRed: 0.22, green: 0.82, blue: 0.72, alpha: 1),
                accentSoft: NSColor(calibratedRed: 0.08, green: 0.29, blue: 0.27, alpha: 1),
                border: NSColor(calibratedWhite: 1, alpha: 0.13),
                caution: NSColor(calibratedRed: 1, green: 0.75, blue: 0.28, alpha: 1),
                danger: NSColor(calibratedRed: 1, green: 0.36, blue: 0.34, alpha: 1),
                scrim: NSColor(calibratedWhite: 0, alpha: 0.46))
        }
        return Palette(
            bg: NSColor(calibratedRed: 0.965, green: 0.965, blue: 0.945, alpha: 1),
            surface: NSColor(calibratedWhite: 1, alpha: 0.94), elevated: .white,
            text: NSColor(calibratedRed: 0.055, green: 0.11, blue: 0.15, alpha: 1),
            secondary: NSColor(calibratedRed: 0.29, green: 0.35, blue: 0.38, alpha: 1),
            tertiary: NSColor(calibratedRed: 0.45, green: 0.49, blue: 0.50, alpha: 1),
            accent: NSColor(calibratedRed: 0.015, green: 0.47, blue: 0.41, alpha: 1),
            accentSoft: NSColor(calibratedRed: 0.82, green: 0.94, blue: 0.91, alpha: 1),
            border: NSColor(calibratedRed: 0.08, green: 0.17, blue: 0.19, alpha: 0.10),
            caution: NSColor(calibratedRed: 0.65, green: 0.40, blue: 0.02, alpha: 1),
            danger: NSColor(calibratedRed: 0.77, green: 0.12, blue: 0.14, alpha: 1),
            scrim: NSColor(calibratedWhite: 0, alpha: 0.28))
    }
}

struct Copy {
    let locale: Locale
    func t(_ en: String, _ zh: String) -> String { locale == .en ? en : zh }
    var tabs: [(String, String)] { [
        (t("Today", "今日"), "sun.max.fill"),
        (t("Activity", "活動"), "figure.run"),
        (t("Goals", "目標"), "target"),
        (t("Nutrition", "營養"), "fork.knife"),
        (t("Sleep", "睡眠"), "moon.zzz.fill")
    ] }
}

func font(_ size: CGFloat, _ weight: NSFont.Weight = .regular) -> NSFont {
    NSFont.systemFont(ofSize: size * scale, weight: weight)
}

func paragraph(_ alignment: NSTextAlignment = .left, line: CGFloat = 3) -> NSMutableParagraphStyle {
    let p = NSMutableParagraphStyle(); p.alignment = alignment; p.lineSpacing = line * scale; return p
}

func text(_ value: String, x: CGFloat, y: CGFloat, w: CGFloat, h: CGFloat, size: CGFloat, weight: NSFont.Weight = .regular,
          color: NSColor, alignment: NSTextAlignment = .left, lines: CGFloat = 3) {
    let attrs: [NSAttributedString.Key: Any] = [.font: font(size, weight), .foregroundColor: color, .paragraphStyle: paragraph(alignment, line: lines)]
    (value as NSString).draw(in: NSRect(x: x*scale, y: canvas.height-(y+h)*scale, width: w*scale, height: h*scale), withAttributes: attrs)
}

func roundRect(_ x: CGFloat, _ y: CGFloat, _ w: CGFloat, _ h: CGFloat, _ r: CGFloat, fill: NSColor, stroke: NSColor? = nil, line: CGFloat = 1) {
    let path = NSBezierPath(roundedRect: NSRect(x: x*scale, y: canvas.height-(y+h)*scale, width: w*scale, height: h*scale), xRadius: r*scale, yRadius: r*scale)
    fill.setFill(); path.fill()
    if let stroke { stroke.setStroke(); path.lineWidth = line*scale; path.stroke() }
}

func line(_ x1: CGFloat, _ y1: CGFloat, _ x2: CGFloat, _ y2: CGFloat, color: NSColor, width: CGFloat = 1) {
    let p = NSBezierPath(); p.move(to: NSPoint(x: x1*scale, y: canvas.height-y1*scale)); p.line(to: NSPoint(x: x2*scale, y: canvas.height-y2*scale)); p.lineWidth = width*scale; color.setStroke(); p.stroke()
}

func symbol(_ name: String, x: CGFloat, y: CGFloat, size: CGFloat, color: NSColor) {
    guard let base = NSImage(systemSymbolName: name, accessibilityDescription: nil) else {
        text("•", x: x, y: y, w: size, h: size, size: size*0.7, weight: .bold, color: color, alignment: .center); return
    }
    let config = NSImage.SymbolConfiguration(pointSize: size*scale, weight: .medium)
        .applying(NSImage.SymbolConfiguration(hierarchicalColor: color))
    let image = base.withSymbolConfiguration(config) ?? base
    image.draw(in: NSRect(x: x*scale, y: canvas.height-(y+size)*scale, width: size*scale, height: size*scale), from: .zero, operation: .sourceOver, fraction: 1)
}

func badge(_ label: String, icon: String, x: CGFloat, y: CGFloat, width: CGFloat, p: Palette, caution: Bool = false) {
    let c = caution ? p.caution : p.accent
    roundRect(x, y, width, 30, 15, fill: c.withAlphaComponent(0.12))
    symbol(icon, x: x+9, y: y+7, size: 16, color: c)
    text(label, x: x+31, y: y+5, w: width-38, h: 21, size: 12, weight: .semibold, color: c)
}

func header(_ title: String, c: Copy, p: Palette, settings: Bool = true) {
    text("9:41", x: 26, y: 17, w: 70, h: 22, size: 14, weight: .semibold, color: p.text)
    symbol("cellularbars", x: 337, y: 19, size: 16, color: p.text)
    symbol("wifi", x: 365, y: 19, size: 16, color: p.text)
    symbol("battery.100", x: 394, y: 18, size: 22, color: p.text)
    text(title, x: 20, y: 64, w: 310, h: 50, size: 34, weight: .bold, color: p.text)
    if settings {
        roundRect(369, 61, 45, 45, 22.5, fill: p.surface, stroke: p.border)
        symbol("gearshape", x: 380, y: 72, size: 23, color: p.text)
    }
}

func tabBar(selected: Int, c: Copy, p: Palette) {
    roundRect(12, 827, 406, 88, 28, fill: p.surface, stroke: p.border)
    for (i, item) in c.tabs.enumerated() {
        let cellX = 16 + CGFloat(i)*80
        if i == selected { roundRect(cellX+4, 834, 72, 68, 21, fill: p.accentSoft) }
        let color = i == selected ? p.accent : p.secondary
        symbol(item.1, x: cellX+29, y: 842, size: 21, color: color)
        text(item.0, x: cellX, y: 872, w: 80, h: 22, size: c.locale == .en ? 9.5 : 10.5, weight: i == selected ? .semibold : .medium, color: color, alignment: .center, lines: 0)
    }
}

func card(x: CGFloat = 16, y: CGFloat, w: CGFloat = 398, h: CGFloat, p: Palette, accent: Bool = false) {
    roundRect(x, y, w, h, 22, fill: accent ? p.accentSoft : p.surface, stroke: p.border)
}

func rootContent(index: Int, c: Copy, p: Palette) {
    switch index {
    case 0:
        card(y: 126, h: 168, p: p, accent: true)
        badge(c.t("SYNTHETIC EXAMPLE", "模擬範例"), icon: "checkmark.shield", x: 34, y: 143, width: c.locale == .en ? 166 : 116, p: p)
        text(c.t("Steady today", "今天狀態平穩"), x: 34, y: 188, w: 250, h: 37, size: 26, weight: .bold, color: p.text)
        text(c.t("Enough recent signals for a gentle plan", "近期訊號足以提供溫和建議"), x: 34, y: 230, w: 330, h: 48, size: 16, color: p.secondary)
        card(y: 310, h: 142, p: p)
        text(c.t("Daily guidance", "每日建議"), x: 34, y: 331, w: 230, h: 28, size: 20, weight: .semibold, color: p.text)
        text(c.t("Keep today comfortable. A light walk and your usual bedtime are enough.", "今天保持舒適即可。輕鬆散步並維持平常就寢時間。"), x: 34, y: 369, w: 344, h: 68, size: 16, color: p.secondary)
        card(y: 468, h: 140, p: p)
        text(c.t("Your priorities", "你的優先目標"), x: 34, y: 490, w: 240, h: 27, size: 19, weight: .semibold, color: p.text)
        text(c.t("Activity · Nutrition · Sleep", "活動・營養・睡眠"), x: 34, y: 529, w: 310, h: 25, size: 16, color: p.secondary)
        text(c.t("Review goals", "查看目標"), x: 34, y: 568, w: 130, h: 24, size: 15, weight: .semibold, color: p.accent)
        symbol("chevron.right", x: 371, y: 521, size: 18, color: p.tertiary)
    case 1:
        card(y: 126, h: 177, p: p, accent: true)
        badge(c.t("THIS WEEK", "本週"), icon: "calendar", x: 34, y: 144, width: c.locale == .en ? 110 : 84, p: p)
        text(c.t("3 movement days", "3 個活動日"), x: 34, y: 190, w: 300, h: 38, size: 28, weight: .bold, color: p.text)
        text(c.t("120 minutes · 2 workouts · 1 strength day", "120 分鐘・2 次運動・1 個肌力日"), x: 34, y: 239, w: 345, h: 43, size: 15, color: p.secondary)
        card(y: 319, h: 142, p: p)
        text(c.t("Build consistency", "建立規律"), x: 34, y: 342, w: 300, h: 29, size: 21, weight: .semibold, color: p.text)
        badge(c.t("QUALITATIVE", "質性追蹤"), icon: "checkmark.circle", x: 34, y: 389, width: c.locale == .en ? 132 : 108, p: p)
        symbol("chevron.right", x: 371, y: 368, size: 18, color: p.tertiary)
        card(y: 477, h: 76, p: p)
        symbol("plus.circle.fill", x: 34, y: 501, size: 25, color: p.accent)
        text(c.t("Add activity goal", "新增活動目標"), x: 73, y: 499, w: 280, h: 28, size: 18, weight: .semibold, color: p.text)
        text(c.t("Manual check-ins remain available when health data is unavailable.", "健康資料無法使用時，仍可手動回報。"), x: 22, y: 579, w: 386, h: 56, size: 14, color: p.secondary, alignment: .center)
    case 2:
        card(y: 126, h: 124, p: p, accent: true)
        text(c.t("Your priorities", "你的優先目標"), x: 34, y: 150, w: 260, h: 31, size: 23, weight: .bold, color: p.text)
        text(c.t("Activity · Nutrition · Sleep", "活動・營養・睡眠"), x: 34, y: 196, w: 320, h: 27, size: 16, color: p.secondary)
        let rows = [(c.t("Build consistency", "建立規律"), c.t("Activity · Active", "活動・進行中"), "figure.run"), (c.t("Balanced meals", "均衡餐食"), c.t("Nutrition · Active", "營養・進行中"), "fork.knife")]
        for (i,row) in rows.enumerated() {
            let y = CGFloat(267 + i*112); card(y: y, h: 96, p: p)
            symbol(row.2, x: 34, y: y+31, size: 27, color: p.accent)
            text(row.0, x: 78, y: y+18, w: 250, h: 27, size: 18, weight: .semibold, color: p.text)
            text(row.1, x: 78, y: y+53, w: 250, h: 22, size: 14, color: p.secondary)
            symbol("chevron.right", x: 371, y: y+39, size: 17, color: p.tertiary)
        }
        card(y: 503, h: 76, p: p)
        symbol("plus.circle.fill", x: 34, y: 527, size: 25, color: p.accent)
        text(c.t("Add a goal", "新增目標"), x: 73, y: 525, w: 260, h: 28, size: 18, weight: .semibold, color: p.text)
    case 3:
        card(y: 126, h: 170, p: p, accent: true)
        badge(c.t("MEAL CHECK-INS", "餐點回報"), icon: "fork.knife", x: 34, y: 144, width: c.locale == .en ? 152 : 106, p: p)
        text(c.t("2 of 3 checked in", "已回報 2 / 3 餐"), x: 34, y: 190, w: 320, h: 38, size: 27, weight: .bold, color: p.text)
        text(c.t("A simple record, not a lab-accurate estimate", "簡單紀錄，不是實驗室等級估算"), x: 34, y: 241, w: 345, h: 42, size: 15, color: p.secondary)
        card(y: 312, h: 132, p: p)
        text(c.t("Balanced meals", "均衡餐食"), x: 34, y: 335, w: 280, h: 28, size: 20, weight: .semibold, color: p.text)
        text(c.t("Add vegetables to one meal", "其中一餐加入蔬菜"), x: 34, y: 377, w: 290, h: 26, size: 16, color: p.secondary)
        badge(c.t("QUALITATIVE", "質性追蹤"), icon: "checkmark.circle", x: 34, y: 406, width: c.locale == .en ? 132 : 108, p: p)
        card(y: 460, h: 76, p: p)
        symbol("plus.circle.fill", x: 34, y: 484, size: 25, color: p.accent)
        text(c.t("Check in a meal", "回報一餐"), x: 73, y: 482, w: 260, h: 28, size: 18, weight: .semibold, color: p.text)
    default:
        card(y: 126, h: 174, p: p, accent: true)
        badge(c.t("LAST NIGHT", "昨晚"), icon: "moon.zzz", x: 34, y: 144, width: c.locale == .en ? 118 : 86, p: p)
        text(c.t("7 hr 32 min", "7 小時 32 分"), x: 34, y: 190, w: 300, h: 38, size: 28, weight: .bold, color: p.text)
        text(c.t("Complete sleep · refreshed 8:10 AM", "完整睡眠・上午 8:10 更新"), x: 34, y: 241, w: 345, h: 42, size: 15, color: p.secondary)
        card(y: 316, h: 137, p: p)
        text(c.t("Protect a steady bedtime", "維持穩定就寢時間"), x: 34, y: 339, w: 310, h: 28, size: 20, weight: .semibold, color: p.text)
        text(c.t("Aim for your usual window tonight", "今晚以平常的時間範圍為目標"), x: 34, y: 381, w: 325, h: 48, size: 16, color: p.secondary)
        card(y: 469, h: 114, p: p)
        text(c.t("Recent pattern", "近期趨勢"), x: 34, y: 491, w: 200, h: 27, size: 18, weight: .semibold, color: p.text)
        text(c.t("Within your personal baseline", "符合你的個人基線"), x: 34, y: 531, w: 290, h: 26, size: 16, color: p.secondary)
        symbol("equal.circle.fill", x: 365, y: 510, size: 25, color: p.accent)
    }
    text(c.t("Fitness & lifestyle information only · Not medical advice", "僅供健身與生活風格參考・不構成醫療建議"), x: 22, y: 772, w: 386, h: 38, size: 12, color: p.tertiary, alignment: .center)
}

func drawRoot(index: Int, mode: Appearance, locale: Locale) {
    let p = Palette.make(mode), c = Copy(locale: locale)
    let title = c.tabs[index].0
    makeImage(path: "\(mode.rawValue)-\(locale.rawValue)/\(String(format: "%02d", index+1))-\(title.asciiSlug)-root-\(mode.rawValue)-\(locale.rawValue)-v0.5.png", p: p) {
        header(title, c: c, p: p); rootContent(index: index, c: c, p: p); tabBar(selected: index, c: c, p: p)
    }
}

func drawSettings(origin: Int, mode: Appearance, locale: Locale) {
    let p = Palette.make(mode), c = Copy(locale: locale), originName = c.tabs[origin].0
    makeImage(path: "\(mode.rawValue)-\(locale.rawValue)/\(String(format: "%02d", origin+6))-settings-from-\(originName.asciiSlug)-\(mode.rawValue)-\(locale.rawValue)-v0.5.png", p: p) {
        text("9:41", x: 26, y: 17, w: 70, h: 22, size: 14, weight: .semibold, color: p.text)
        symbol("wifi", x: 365, y: 19, size: 16, color: p.text); symbol("battery.100", x: 394, y: 18, size: 22, color: p.text)
        text(c.t("Settings", "設定"), x: 20, y: 67, w: 260, h: 44, size: 31, weight: .bold, color: p.text)
        text(c.t("Done", "完成"), x: 350, y: 72, w: 64, h: 28, size: 17, weight: .semibold, color: p.accent, alignment: .right)
        badge(c.t("RETURN TO \(originName.uppercased())", "返回「\(originName)」"), icon: "arrow.uturn.backward.circle", x: 16, y: 124, width: c.locale == .en ? 200 : 142, p: p)
        text(c.t("Done returns to the same tab and preserves its navigation state.", "完成後返回原分頁，並保留原本的導覽狀態。"), x: 20, y: 166, w: 390, h: 50, size: 14, color: p.secondary)
        let groups: [(String, [(String,String,String)])] = [
            (c.t("APPLE HEALTH", "APPLE 健康"), [(c.t("Integration not enabled", "尚未啟用整合"), "heart.slash", "arrow.up.right")]),
            (c.t("GOAL DATA & DELETION", "目標資料與刪除"), [(c.t("Local and ephemeral goal data", "本機暫存的目標資料"), "iphone", "chevron.right"), (c.t("Delete local goal history", "刪除本機目標紀錄"), "trash", "chevron.right")]),
            (c.t("PRIVACY BOUNDARIES", "隱私邊界"), [(c.t("No account or identity", "無帳號或身分資料"), "person.crop.circle.badge.xmark", "chevron.right"), (c.t("No network or cloud", "無網路或雲端"), "network.slash", "chevron.right")]),
            (c.t("ABOUT", "關於"), [(c.t("Fitness & lifestyle only", "僅供健身與生活風格參考"), "info.circle", "chevron.right")])
        ]
        var y: CGFloat = 220
        for group in groups {
            text(group.0, x: 24, y: y, w: 380, h: 22, size: 12, weight: .semibold, color: p.secondary); y += 29
            card(y: y, h: CGFloat(group.1.count)*56, p: p)
            for (i,row) in group.1.enumerated() {
                let ry = y + CGFloat(i)*56
                symbol(row.1, x: 32, y: ry+17, size: 22, color: row.1 == "trash" ? p.danger : p.accent)
                text(row.0, x: 70, y: ry+14, w: 285, h: 28, size: 16, weight: .medium, color: row.1 == "trash" ? p.danger : p.text)
                symbol(row.2, x: 375, y: ry+19, size: 16, color: p.tertiary)
                if i < group.1.count-1 { line(70, ry+55, 398, ry+55, color: p.border) }
            }
            y += CGFloat(group.1.count)*56 + 14
        }
        text(c.t("System appearance and App Language are respected automatically.", "自動依照系統外觀與 App 語言設定。"), x: 22, y: 780, w: 386, h: 42, size: 13, color: p.tertiary, alignment: .center)
    }
}

enum EdgeState: String, CaseIterable {
    case empty, loading, error, offline, denied, stale, conflicting
    var number: Int { EdgeState.allCases.firstIndex(of: self)! + 1 }
}

func drawEdge(_ state: EdgeState, mode: Appearance, locale: Locale) {
    let p = Palette.make(mode), c = Copy(locale: locale)
    let details: (String,String,String,String,String,String,Bool)
    switch state {
    case .empty: details = ("No goals yet", "尚未建立目標", "Choose one small priority when you’re ready.", "準備好時，選擇一個小目標即可。", "Add a goal", "新增目標", false)
    case .loading: details = ("Updating your summary", "正在更新摘要", "This usually takes a moment. You can still use the other tabs.", "通常只需要一點時間。你仍可使用其他分頁。", "Continue browsing", "繼續瀏覽", false)
    case .error: details = ("Summary unavailable", "目前無法顯示摘要", "Your previous information is unchanged. Try again when convenient.", "先前資訊沒有變更。方便時再試一次。", "Try again", "再試一次", false)
    case .offline: details = ("You’re offline", "目前離線", "Saved on-device information remains available. New summaries wait for a connection.", "裝置上已儲存的資訊仍可使用。新的摘要會等候連線。", "View saved information", "查看已儲存資訊", false)
    case .denied: details = ("No health data available", "目前沒有可用的健康資料", "Apple protects permission details. Check access or continue with manual tracking.", "Apple 會保護權限細節。請檢查存取權，或繼續手動追蹤。", "Check Apple Health access", "檢查 Apple Health 存取權", true)
    case .stale: details = ("Last updated 3 days ago", "上次更新是 3 天前", "We won’t treat older information as current. Today’s guidance stays conservative.", "我們不會把較舊資訊當成目前狀態。今天的建議會保持保守。", "Review available signals", "查看可用訊號", true)
    case .conflicting: details = ("Signals don’t agree", "訊號並不一致", "No score is shown. Keep activity comfortable and check again later.", "目前不顯示分數。活動請保持舒適，稍後再查看。", "See contributing signals", "查看影響訊號", true)
    }
    makeImage(path: "edge-states/\(String(format: "%02d", state.number))-\(state.rawValue)-\(mode.rawValue)-\(locale.rawValue)-v0.5.png", p: p) {
        header(c.t("Today", "今日"), c: c, p: p)
        card(y: 145, h: 392, p: p)
        let iconName: String = state == .loading ? "arrow.triangle.2.circlepath" : state == .empty ? "target" : state == .offline ? "wifi.slash" : state == .denied ? "heart.slash" : state == .stale ? "clock.badge.exclamationmark" : state == .conflicting ? "arrow.triangle.branch" : "exclamationmark.arrow.triangle.2.circlepath"
        roundRect(171, 184, 88, 88, 29, fill: (details.6 ? p.caution : p.accent).withAlphaComponent(0.12))
        symbol(iconName, x: 195, y: 208, size: 40, color: details.6 ? p.caution : p.accent)
        text(c.t(details.0, details.1), x: 44, y: 302, w: 342, h: 78, size: 25, weight: .bold, color: p.text, alignment: .center)
        text(c.t(details.2, details.3), x: 45, y: 383, w: 340, h: 78, size: 16, color: p.secondary, alignment: .center)
        roundRect(48, 478, 334, 48, 15, fill: p.accent)
        text(c.t(details.4, details.5), x: 64, y: 489, w: 302, h: 26, size: 16, weight: .semibold, color: mode == .dark ? NSColor.black : NSColor.white, alignment: .center)
        card(y: 556, h: 107, p: p, accent: details.6)
        text(c.t("Conservative fallback", "保守替代方式"), x: 34, y: 579, w: 280, h: 27, size: 18, weight: .semibold, color: p.text)
        text(c.t("No diagnosis or treatment guidance is shown.", "不顯示診斷或治療建議。"), x: 34, y: 619, w: 330, h: 27, size: 14, color: p.secondary)
        text(c.t("Fitness & lifestyle information only · Not medical advice", "僅供健身與生活風格參考・不構成醫療建議"), x: 22, y: 772, w: 386, h: 38, size: 12, color: p.tertiary, alignment: .center)
        tabBar(selected: 0, c: c, p: p)
    }
}

func drawAX(locale: Locale) {
    let p = Palette.make(.light), c = Copy(locale: locale)
    makeImage(path: "accessibility/01-settings-ax5-light-\(locale.rawValue)-v0.5.png", p: p) {
        text(c.t("Settings", "設定"), x: 18, y: 55, w: 270, h: 70, size: 42, weight: .bold, color: p.text)
        text(c.t("Done", "完成"), x: 335, y: 72, w: 78, h: 36, size: 22, weight: .semibold, color: p.accent, alignment: .right)
        text(c.t("Accessibility XXXL reflow", "輔助使用特大字體重排"), x: 20, y: 133, w: 390, h: 64, size: 24, weight: .semibold, color: p.text)
        card(y: 214, h: 187, p: p)
        symbol("heart.text.square", x: 34, y: 238, size: 34, color: p.accent)
        text(c.t("Apple Health access", "Apple Health 存取權"), x: 34, y: 292, w: 342, h: 78, size: 29, weight: .semibold, color: p.text)
        symbol("arrow.up.right", x: 365, y: 360, size: 21, color: p.tertiary)
        card(y: 423, h: 230, p: p)
        symbol("accessibility", x: 34, y: 447, size: 34, color: p.accent)
        text(c.t("Goal data & deletion", "目標資料與刪除"), x: 34, y: 501, w: 342, h: 118, size: 29, weight: .semibold, color: p.text)
        symbol("arrow.up.right", x: 365, y: 614, size: 21, color: p.tertiary)
        text(c.t("Cards expand vertically; labels wrap; controls remain at least 44 points.", "卡片向下延伸、標籤自動換行，控制項維持至少 44 點。"), x: 24, y: 689, w: 382, h: 100, size: 20, color: p.secondary)
    }
}

func drawAXRoot(index: Int, locale: Locale) {
    let p = Palette.make(.light), c = Copy(locale: locale), title = c.tabs[index].0
    let headlines = [
        c.t("Steady today", "今天狀態平穩"),
        c.t("3 movement days", "3 個活動日"),
        c.t("Your priorities", "你的優先目標"),
        c.t("2 of 3 checked in", "已回報 2 / 3 餐"),
        c.t("7 hr 32 min", "7 小時 32 分")
    ]
    let supports = [
        c.t("Enough recent signals for a gentle plan", "近期訊號足以提供溫和建議"),
        c.t("Manual check-ins remain available", "仍可使用手動回報"),
        c.t("Activity · Nutrition · Sleep", "活動・營養・睡眠"),
        c.t("A simple record, not a lab-accurate estimate", "簡單紀錄，不是實驗室等級估算"),
        c.t("Within your personal baseline", "符合你的個人基線")
    ]
    makeImage(path: "accessibility/\(String(format: "%02d", index+2))-\(title.asciiSlug)-root-ax5-light-\(locale.rawValue)-v0.5.png", p: p) {
        text(title, x: 18, y: 52, w: 315, h: 72, size: 42, weight: .bold, color: p.text)
        roundRect(366, 57, 48, 48, 24, fill: p.surface, stroke: p.border)
        symbol("gearshape", x: 378, y: 69, size: 24, color: p.text)
        card(y: 150, h: 305, p: p, accent: true)
        symbol(c.tabs[index].1, x: 34, y: 178, size: 40, color: p.accent)
        text(headlines[index], x: 34, y: 246, w: 350, h: 108, size: 35, weight: .bold, color: p.text)
        text(supports[index], x: 34, y: 355, w: 350, h: 82, size: 23, color: p.secondary)
        card(y: 478, h: 178, p: p)
        text(c.t("Content continues below", "內容會繼續向下延伸"), x: 34, y: 506, w: 350, h: 72, size: 28, weight: .semibold, color: p.text)
        text(c.t("The screen scrolls; text is never clipped.", "畫面可捲動，文字不會被截斷。"), x: 34, y: 590, w: 350, h: 58, size: 21, color: p.secondary)
        text(c.t("Fitness & lifestyle only", "僅供健身與生活風格參考"), x: 22, y: 758, w: 386, h: 48, size: 17, color: p.tertiary, alignment: .center)
        tabBar(selected: index, c: c, p: p)
    }
}

func makeImage(path: String, p: Palette, draw: () -> Void) {
    let url = renderRoot.appendingPathComponent(path)
    try? FileManager.default.createDirectory(at: url.deletingLastPathComponent(), withIntermediateDirectories: true)
    let image = NSImage(size: canvas)
    image.lockFocus()
    p.bg.setFill(); NSBezierPath(rect: NSRect(origin: .zero, size: canvas)).fill()
    NSGraphicsContext.current?.imageInterpolation = .high
    draw()
    image.unlockFocus()
    guard let tiff = image.tiffRepresentation, let rep = NSBitmapImageRep(data: tiff), let data = rep.representation(using: .png, properties: [.compressionFactor: 1.0]) else { fatalError("PNG encode failed: \(path)") }
    try! data.write(to: url)
}

extension String {
    var asciiSlug: String {
        let map = ["今日":"today", "活動":"activity", "目標":"goals", "營養":"nutrition", "睡眠":"sleep"]
        if let mapped = map[self] { return mapped }
        return lowercased().replacingOccurrences(of: " ", with: "-")
    }
}

for mode in Appearance.allCases {
    for locale in Locale.allCases {
        for index in 0..<5 { drawRoot(index: index, mode: mode, locale: locale) }
        for origin in 0..<5 { drawSettings(origin: origin, mode: mode, locale: locale) }
        for state in EdgeState.allCases { drawEdge(state, mode: mode, locale: locale) }
    }
}
for locale in Locale.allCases {
    drawAX(locale: locale)
    for index in 0..<5 { drawAXRoot(index: index, locale: locale) }
}
print("Rendered 80 PNG review artifacts to \(renderRoot.path)")
