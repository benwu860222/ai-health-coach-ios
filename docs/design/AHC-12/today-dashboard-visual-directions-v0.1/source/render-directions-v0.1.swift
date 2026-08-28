#!/usr/bin/env swift
import AppKit
import Foundation

// Deterministic comparison renderer for AHC-12 visual directions v0.1.
// Production intent is native SwiftUI + SF Symbols. Raster text is not authoritative copy.

let package = URL(fileURLWithPath: FileManager.default.currentDirectoryPath)
    .appendingPathComponent("docs/design/AHC-12/today-dashboard-visual-directions-v0.1")
let canvas = NSSize(width: 860, height: 1864)
let scale: CGFloat = 2

enum Direction: String, CaseIterable { case a, b }
enum Appearance: String { case light, dark }
enum LocaleID: String { case en, zhHant = "zh-Hant" }
enum Screen: String, CaseIterable {
    case morning, daytime, evening, why, checkin, baseline, conflicting, unavailable
    var number: String { String(format: "%02d", Screen.allCases.firstIndex(of: self)! + 1) }
}

struct Palette {
    let bg, surface, elevated, text, secondary, tertiary, accent, accent2, soft, soft2, border, caution: NSColor
    static func make(_ d: Direction, _ a: Appearance) -> Palette {
        if d == .a && a == .light { return Palette(bg: .hex(0xF6F7F3), surface: .white, elevated: .hex(0xEDF7F4), text: .hex(0x10232C), secondary: .hex(0x526269), tertiary: .hex(0x68787D), accent: .hex(0x087B6C), accent2: .hex(0x245C75), soft: .hex(0xD8EEE8), soft2: .hex(0xE5EEF2), border: .hex(0xD6DFDC), caution: .hex(0x95610A)) }
        if d == .a && a == .dark { return Palette(bg: .hex(0x08141A), surface: .hex(0x142128), elevated: .hex(0x17312F), text: .hex(0xF4F8F7), secondary: .hex(0xBBC8C9), tertiary: .hex(0x9BAAAC), accent: .hex(0x43D4BE), accent2: .hex(0x72BCE0), soft: .hex(0x164840), soft2: .hex(0x193A49), border: .hex(0x33464D), caution: .hex(0xF5C15B)) }
        if d == .b && a == .light { return Palette(bg: .hex(0xFFF9F3), surface: .white, elevated: .hex(0xFFF0E5), text: .hex(0x2A2633), secondary: .hex(0x625B6B), tertiary: .hex(0x756E7B), accent: .hex(0xB8435B), accent2: .hex(0x6252A3), soft: .hex(0xFFE0D2), soft2: .hex(0xE9E1FF), border: .hex(0xE7DCD5), caution: .hex(0x8C6200)) }
        return Palette(bg: .hex(0x17131D), surface: .hex(0x241E2A), elevated: .hex(0x35232B), text: .hex(0xFFF8F4), secondary: .hex(0xD2C6CF), tertiary: .hex(0xB6AAB5), accent: .hex(0xFF8799), accent2: .hex(0xB7A5FF), soft: .hex(0x57303B), soft2: .hex(0x393052), border: .hex(0x493F4D), caution: .hex(0xFFD276))
    }
}

extension NSColor {
    static func hex(_ v: Int, alpha: CGFloat = 1) -> NSColor { NSColor(calibratedRed: CGFloat((v >> 16) & 255)/255, green: CGFloat((v >> 8) & 255)/255, blue: CGFloat(v & 255)/255, alpha: alpha) }
}

struct Copy {
    let locale: LocaleID
    func t(_ en: String, _ zh: String) -> String { locale == .en ? en : zh }
    var tabs: [(String,String)] { [(t("Today","今日"),"sun.max.fill"),(t("Activity","活動"),"figure.run"),(t("Goals","目標"),"target"),(t("Nutrition","營養"),"fork.knife"),(t("Sleep","睡眠"),"moon.zzz.fill")] }
}

func font(_ s: CGFloat, _ w: NSFont.Weight = .regular, rounded: Bool = false) -> NSFont {
    let base = NSFont.systemFont(ofSize: s*scale, weight: w)
    guard rounded, let descriptor = base.fontDescriptor.withDesign(.rounded) else { return base }
    return NSFont(descriptor: descriptor, size: s*scale) ?? base
}
func text(_ value: String, _ x: CGFloat, _ y: CGFloat, _ w: CGFloat, _ h: CGFloat, _ s: CGFloat, _ weight: NSFont.Weight, _ color: NSColor, align: NSTextAlignment = .left, rounded: Bool = false) {
    let p = NSMutableParagraphStyle(); p.alignment = align; p.lineSpacing = 3*scale
    (value as NSString).draw(in: NSRect(x: x*scale, y: canvas.height-(y+h)*scale, width: w*scale, height: h*scale), withAttributes: [.font: font(s,weight,rounded:rounded),.foregroundColor:color,.paragraphStyle:p])
}
func rr(_ x: CGFloat,_ y: CGFloat,_ w: CGFloat,_ h: CGFloat,_ r: CGFloat,_ fill: NSColor,_ stroke: NSColor? = nil,_ line: CGFloat = 1) {
    let p = NSBezierPath(roundedRect: NSRect(x:x*scale,y:canvas.height-(y+h)*scale,width:w*scale,height:h*scale),xRadius:r*scale,yRadius:r*scale); fill.setFill(); p.fill(); if let stroke { stroke.setStroke(); p.lineWidth=line*scale; p.stroke() }
}
func rule(_ x: CGFloat,_ y: CGFloat,_ w: CGFloat,_ c: NSColor) { rr(x,y,w,1,0,c) }
func symbol(_ n:String,_ x:CGFloat,_ y:CGFloat,_ s:CGFloat,_ c:NSColor) {
    guard let base=NSImage(systemSymbolName:n,accessibilityDescription:nil) else { return }
    let im=base.withSymbolConfiguration(NSImage.SymbolConfiguration(pointSize:s*scale,weight:.medium).applying(.init(hierarchicalColor:c))) ?? base
    im.draw(in:NSRect(x:x*scale,y:canvas.height-(y+s)*scale,width:s*scale,height:s*scale))
}
func card(_ y:CGFloat,_ h:CGFloat,_ p:Palette,_ d:Direction, accent:Bool=false) { rr(16,y,398,h,d == .a ? 20:28,accent ? p.elevated:p.surface,p.border) }
func label(_ value:String,_ icon:String,_ x:CGFloat,_ y:CGFloat,_ width:CGFloat,_ p:Palette,_ d:Direction, alt:Bool=false) {
    let c=alt ? p.accent2:p.accent; rr(x,y,width,30,15,(alt ? p.soft2:p.soft)); symbol(icon,x+9,y+7,16,c); text(value,x+31,y+5,width-38,21,11,.semibold,c,rounded:d == .b)
}
func statusBar(_ p:Palette) { text("9:41",26,17,70,22,14,.semibold,p.text); symbol("cellularbars",337,19,16,p.text); symbol("wifi",365,19,16,p.text); symbol("battery.100",394,18,22,p.text) }
func header(_ title:String,_ c:Copy,_ p:Palette,_ d:Direction, settings:Bool=true) {
    statusBar(p); text(title,20,61,320,52,d == .a ? 33:35,.bold,p.text,rounded:d == .b)
    if settings { rr(369,61,45,45,22.5,p.surface,p.border); symbol("gearshape",380,72,23,p.text) }
}
func nav(_ c:Copy,_ p:Palette,_ d:Direction) {
    rr(12,827,406,88,d == .a ? 27:32,p.surface,p.border)
    for (i,item) in c.tabs.enumerated() { let x=16+CGFloat(i)*80; if i==0 { rr(x+4,834,72,68,d == .a ? 20:26,d == .a ? p.soft:p.soft2) }; let col=i==0 ? (d == .a ? p.accent:p.accent2):p.secondary; symbol(item.1,x+29,842,21,col); text(item.0,x,872,80,22,c.locale == .en ? 9.5:10.5,i==0 ? .semibold:.medium,col,align:.center,rounded:d == .b) }
}
func footer(_ c:Copy,_ p:Palette) { text(c.t("Fitness & lifestyle information only · Not medical advice","僅供健身與生活方式參考・不構成醫療建議"),28,789,374,28,11,.medium,p.tertiary,align:.center) }
func blob(_ x:CGFloat,_ y:CGFloat,_ size:CGFloat,_ icon:String,_ p:Palette) { rr(x,y,size,size,size/2,p.soft2); symbol(icon,x+size*0.26,y+size*0.26,size*0.48,p.accent2) }

func morning(_ c:Copy,_ p:Palette,_ d:Direction) {
    header(c.t("Good morning","早安"),c,p,d); text(c.t("Updated 7:18 AM · Synthetic preview","上午 7:18 更新・模擬預覽"),20,108,360,22,11,.medium,p.secondary)
    card(137,126,p,d,accent:true); label(c.t("TODAY'S STATUS","今日狀態"),"waveform.path.ecg",34,154,c.locale == .en ? 146:112,p,d); text(c.t("Keep it steady today","今天保持平穩"),34,194,330,35,24,.bold,p.text,rounded:d == .b); text(c.t("Around your usual pattern · Moderate confidence","接近平常模式・中等信心"),34,232,340,24,14,.medium,p.secondary)
    if d == .b { blob(338,151,52,"sun.horizon.fill",p) }
    text(c.t("How do you feel?","你感覺如何？"),20,280,300,28,19,.semibold,p.text,rounded:d == .b); card(314,70,p,d); let vals=[c.t("ENERGY\nOkay","精神\n尚可"),c.t("SORENESS\nSome","痠痛\n一些"),c.t("STRESS\nMedium","壓力\n中等")]; for i in 0..<3 { text(vals[i],34+CGFloat(i)*127,327,110,48,11,.semibold,i == 0 ? p.accent:p.text,rounded:d == .b) }
    card(400,204,p,d,accent:d == .b); label(c.t("TODAY'S ONE PLAN","今日唯一計畫"),"figure.walk",34,418,c.locale == .en ? 168:128,p,d,alt:d == .b); text(c.t("Keep your planned session comfortable","讓原定活動保持舒適"),34,460,338,54,20,.bold,p.text,rounded:d == .b); text(c.t("20–40 min · Easy conversational effort","20–40 分鐘・能輕鬆交談的強度"),34,516,340,24,14,.medium,p.secondary); text(c.t("Sleep is near usual; soreness is “Some.”","睡眠接近平常；痠痛為「一些」。"),34,546,340,24,13,.regular,p.secondary); rr(34,574,112,40,14,p.accent); text(c.t("Mark done","標記完成"),34,584,112,22,13,.semibold,.white,align:.center); rr(156,574,84,40,14,p.surface,p.border); text(c.t("Adjust","調整"),156,584,84,22,13,.semibold,p.text,align:.center); text(c.t("Why this plan","為何這樣安排"),250,584,140,22,12,.semibold,d == .a ? p.accent:p.accent2)
    text(c.t("Observations","觀察"),20,620,250,27,18,.semibold,p.text); card(650,84,p,d); let rows=[c.t("Sleep\nNear usual · 7:10 AM","睡眠\n接近平常・上午 7:10"),c.t("Activity & load\nUsual · Yesterday","活動與負荷\n平常・昨天"),c.t("Overnight signals\nMixed · 6:55 AM","夜間訊號\n不一致・上午 6:55")]; let xs:[CGFloat]=[34,170,302]; for i in 0..<3 { text(rows[i],xs[i],662,i == 2 ? 104:112,62,10.5,.medium,i == 2 ? p.caution:p.text) }
    card(744,42,p,d); symbol("target",34,755,20,p.accent); text(c.t("Your priorities · Move more · Sleep routine · +1","你的優先目標・多活動・睡眠規律・+1"),64,751,330,28,11.5,.semibold,p.text)
    text(c.t("Fitness & lifestyle information only · Not medical advice","僅供健身與生活方式參考・不構成醫療建議"),28,794,374,24,10.5,.medium,p.tertiary,align:.center); nav(c,p,d)
}

func daytime(_ c:Copy,_ p:Palette,_ d:Direction) {
    header(c.t("Good afternoon","午安"),c,p,d); text(c.t("Updated 1:05 PM · Synthetic preview","下午 1:05 更新・模擬預覽"),20,108,360,22,11,.medium,p.secondary)
    card(137,104,p,d,accent:true); label(c.t("TODAY'S STATUS","今日狀態"),"equal.circle",34,153,c.locale == .en ? 146:112,p,d); text(c.t("Keep it steady today","今天保持平穩"),34,192,270,32,22,.bold,p.text,rounded:d == .b); text(c.t("Moderate confidence","中等信心"),286,195,110,22,12,.semibold,p.secondary,align:.right)
    card(257,224,p,d,accent:d == .b); label(c.t("PLAN IN PROGRESS","計畫進行中"),"figure.walk.motion",34,275,c.locale == .en ? 160:122,p,d,alt:d == .b); text(c.t("Keep the remaining effort easy","讓剩餘活動保持輕鬆"),34,318,344,34,22,.bold,p.text,rounded:d == .b); text(c.t("Recent activity is above your usual midday load.","近期活動高於你平常的午間負荷。"),34,360,340,48,14,.regular,p.secondary); text(c.t("10–20 min remaining · Easy conversation","剩餘 10–20 分鐘・能輕鬆交談"),34,414,340,24,14,.medium,p.text); rr(34,447,112,40,14,p.accent); text(c.t("Mark done","標記完成"),34,457,112,22,13,.semibold,.white,align:.center); text(c.t("Adjust","調整"),165,457,84,22,13,.semibold,d == .a ? p.accent:p.accent2)
    text(c.t("Your check-in","你的回報"),20,507,250,27,18,.semibold,p.text); card(540,60,p,d); text(c.t("Energy Okay · Soreness Some · Stress Medium","精神尚可・痠痛一些・壓力中等"),34,557,320,24,12,.medium,p.text); text(c.t("Edit","編輯"),360,557,36,22,12,.semibold,p.accent,align:.right)
    text(c.t("Observations","觀察"),20,621,250,27,18,.semibold,p.text); card(654,108,p,d); let rows=[c.t("Sleep","睡眠")+"  ·  "+c.t("Near usual","接近平常"),c.t("Activity & load","活動與負荷")+"  ·  "+c.t("Above usual","高於平常"),c.t("Overnight signals","夜間訊號")+"  ·  "+c.t("Mixed","不一致")]; for i in 0..<3 { text(rows[i],34,668+CGFloat(i)*30,350,22,13,.medium,i == 2 ? p.caution:p.text) }
    card(765,42,p,d); text(c.t("Priorities · Move more · Sleep routine · +1","優先目標・多活動・睡眠規律・+1"),34,775,350,22,12,.semibold,p.text); text(c.t("Fitness & lifestyle information only · Not medical advice","僅供健身與生活方式參考・不構成醫療建議"),28,798,374,22,10.5,.medium,p.tertiary,align:.center); nav(c,p,d)
}

func evening(_ c:Copy,_ p:Palette,_ d:Direction) {
    header(c.t("Good evening","晚安"),c,p,d); text(c.t("Updated 7:42 PM · Synthetic preview","下午 7:42 更新・模擬預覽"),20,108,360,22,11,.medium,p.secondary)
    card(137,104,p,d,accent:true); label(c.t("TODAY'S STATUS","今日狀態"),"moon.stars",34,153,c.locale == .en ? 146:112,p,d); text(c.t("Keep the evening easy","今晚保持輕鬆"),34,192,330,32,22,.bold,p.text,rounded:d == .b)
    card(257,170,p,d,accent:d == .b); label(c.t("PLAN COMPLETED","計畫已完成"),"checkmark.circle.fill",34,275,c.locale == .en ? 148:120,p,d,alt:d == .b); text(c.t("Comfortable activity complete","舒適活動已完成"),34,318,330,34,22,.bold,p.text,rounded:d == .b); text(c.t("No harder replacement is added today.","今天不會再加入更高強度的活動。"),34,361,340,43,14,.regular,p.secondary); text(c.t("Review why this plan","查看安排原因"),34,402,200,22,13,.semibold,d == .a ? p.accent:p.accent2)
    card(443,116,p,d); symbol("bed.double.fill",34,467,27,d == .a ? p.accent:p.accent2); text(c.t("Wind down","準備放鬆"),74,461,260,28,20,.bold,p.text,rounded:d == .b); text(c.t("Keep your usual bedtime routine. Gentle mobility is optional.","維持平常的睡前習慣；可選擇溫和伸展。"),34,500,344,47,14,.regular,p.secondary)
    text(c.t("Today at a glance","今日概覽"),20,580,300,28,18,.semibold,p.text); card(614,104,p,d); text(c.t("Sleep · Near usual\nActivity & load · Above usual\nOvernight signals · Mixed","睡眠・接近平常\n活動與負荷・高於平常\n夜間訊號・不一致"),34,628,340,80,13,.medium,p.text)
    card(724,70,p,d); text(c.t("Optional nutrition check-in","選填營養回報"),34,734,300,22,14,.semibold,p.text); text(c.t("Regular meal · Produce · Protein · Hydration\nSkip · No streak or penalty","規律用餐・蔬果・蛋白質・補充水分\n略過・沒有連續紀錄或懲罰"),34,758,350,34,10.5,.medium,p.secondary); text(c.t("Fitness & lifestyle information only · Not medical advice","僅供健身與生活方式參考・不構成醫療建議"),28,798,374,22,10.5,.medium,p.tertiary,align:.center); nav(c,p,d)
}

func why(_ c:Copy,_ p:Palette,_ d:Direction) {
    header(c.t("Why this plan","為何這樣安排"),c,p,d,settings:false); text(c.t("Done","完成"),360,79,52,24,15,.semibold,d == .a ? p.accent:p.accent2,align:.right)
    card(126,112,p,d,accent:true); label(c.t("CONFIDENCE","信心"),"gauge.with.dots.needle.50percent",34,144,c.locale == .en ? 132:94,p,d); text(c.t("Moderate","中等"),34,184,180,33,23,.bold,p.text,rounded:d == .b); text(c.t("Coverage + freshness + agreement — not accuracy","涵蓋度＋新鮮度＋一致性——不是準確度"),34,216,350,22,12,.medium,p.secondary)
    text(c.t("Observations used","採用的觀察"),20,263,300,28,19,.semibold,p.text); card(297,225,p,d); let obs=[c.t("Sleep · Near your usual pattern","睡眠・接近平常模式"),c.t("Activity/load · Around usual","活動／負荷・接近平常"),c.t("Overnight signals · Mixed","夜間訊號・不一致"),c.t("User check-in · Some soreness","使用者回報・一些痠痛")]; let times=[c.t("Updated 7:10 AM · included","上午 7:10 更新・已納入"),c.t("Through yesterday · included","截至昨天・已納入"),c.t("Updated 6:55 AM · included","上午 6:55 更新・已納入"),c.t("Checked 7:20 AM · included","上午 7:20 回報・已納入")]; for i in 0..<4 { text(obs[i],34,312+CGFloat(i)*51,340,22,13,.semibold,i == 2 ? p.caution:p.text); text(times[i],34,334+CGFloat(i)*51,340,20,11,.medium,p.secondary); if i < 3 { rule(34,360+CGFloat(i)*51,344,p.border) } }
    text(c.t("Missing or excluded","缺少或排除"),20,546,300,28,19,.semibold,p.text); card(580,82,p,d); text(c.t("No additional signal is available. Missing access cannot be distinguished from no data.","沒有其他可用訊號。無法區分未授權與沒有資料。"),34,596,344,54,13,.regular,p.secondary)
    text(c.t("How the plan follows","計畫如何形成"),20,686,300,28,19,.semibold,p.text); card(720,104,p,d,accent:d == .b); text(c.t("OBSERVATION  Signals are close to usual; soreness is Some.\nRECOMMENDATION  Keep your planned session comfortable.","觀察　近期訊號接近平常；痠痛為一些。\n建議　讓原定活動保持舒適。"),34,738,346,66,13,.medium,p.text); text(c.t("Experimental fitness heuristic · not clinically validated","實驗性健身推論・未經臨床驗證"),34,805,340,18,10,.medium,p.secondary); text(c.t("Fitness & lifestyle information only · Not medical advice","僅供健身與生活方式參考・不構成醫療建議"),28,878,374,24,11,.medium,p.tertiary,align:.center)
}

func checkin(_ c:Copy,_ p:Palette,_ d:Direction,_ ax:Bool=false) {
    statusBar(p); let mul:CGFloat=ax ? 1.35:1; text(c.t("How do you feel?","你感覺如何？"),20,68,380,55,ax ? 38:31,.bold,p.text,rounded:d == .b); text(c.t("Optional · You can skip or edit later","選填・可略過或稍後編輯"),20,120,380,26,ax ? 17:13,.medium,p.secondary)
    let items=[(c.t("Energy","精神"),c.t("Low       [ Okay ]       High","低　　　［尚可］　　　高"),"bolt.fill"),(c.t("Soreness","痠痛"),c.t("None      [ Some ]      A lot","無　　　［一些］　　　很多"),"figure.walk"),(c.t("Stress","壓力"),c.t("Low      [ Medium ]      High","低　　　［中等］　　　高"),"wind")]; for i in 0..<3 { let y=CGFloat(174+i*(ax ? 157:128)); symbol(items[i].2,20,y+2,24,d == .a ? p.accent:p.accent2); text(items[i].0,54,y,300,30,19*mul,.semibold,p.text,rounded:d == .b); rr(20,y+43,390,ax ? 76:60,d == .a ? 16:22,p.surface,p.border); text(items[i].1,34,y+(ax ? 58:59),362,38,ax ? 19:15,.semibold,p.text,align:.center,rounded:d == .b) }
    let infoY: CGFloat = ax ? 669:574; card(infoY,ax ? 112:94,p,d,accent:true); symbol("arrow.down.heart",34,infoY+24,26,d == .a ? p.accent:p.accent2); text(c.t("Your check-in can keep or lower the plan.\nIt never unlocks a harder plan.","你的回報只會維持或降低計畫強度，\n絕不會解鎖更高強度的計畫。"),76,infoY+18,310,70,ax ? 17:14,.semibold,p.text,rounded:d == .b); rr(20,infoY+(ax ? 138:126),390,52,16,p.accent); text(c.t("Save","儲存"),20,infoY+(ax ? 151:139),390,26,16,.semibold,.white,align:.center); text(c.t("Skip","略過"),20,infoY+(ax ? 198:194),390,26,15,.semibold,d == .a ? p.accent:p.accent2,align:.center); text(c.t("No symptom analysis · No diagnosis · Proposed local-only","不分析症狀・不診斷・建議僅存於本機"),28,ax ? 910:887,374,18,10.5,.medium,p.tertiary,align:.center)
}

func limited(_ screen:Screen,_ c:Copy,_ p:Palette,_ d:Direction) {
    header(c.t("Today","今日"),c,p,d); let conflict=screen == .conflicting; let unavailable=screen == .unavailable
    card(126,142,p,d,accent:true); label(unavailable ? c.t("DATA UNAVAILABLE","資料無法使用") : conflict ? c.t("LOW CONFIDENCE","低信心") : c.t("BUILDING BASELINE","建立基線中"),unavailable ? "heart.slash":conflict ? "arrow.triangle.branch":"chart.line.uptrend.xyaxis",34,145,c.locale == .en ? 170:126,p,d,alt:conflict)
    text(unavailable ? c.t("No recent health data available","目前沒有近期健康資料") : conflict ? c.t("Signals don’t agree","訊號不一致") : c.t("Not enough information yet","目前資訊仍不足"),34,190,340,57,22,.bold,p.text,rounded:d == .b); text(unavailable ? c.t("No denial claim · manual context remains available","不宣稱遭拒絕・仍可手動提供資訊") : conflict ? c.t("No score shown · Low confidence","不顯示分數・低信心") : c.t("Learning your usual pattern · Low confidence","正在了解你的平常模式・低信心"),34,243,340,22,12,.medium,p.secondary)
    card(286,178,p,d,accent:d == .b); label(c.t("CONSERVATIVE PLAN","保守計畫"),"shield.lefthalf.filled",34,305,c.locale == .en ? 172:118,p,d); text(unavailable ? c.t("Choose comfortable activity or rest","選擇舒適活動或休息") : conflict ? c.t("Choose rest or gentle activity","選擇休息或溫和活動") : c.t("Keep activity comfortable","讓活動保持舒適"),34,351,340,55,21,.bold,p.text,rounded:d == .b); text(unavailable ? c.t("Use how you feel to adjust.","依照你的感受調整。") : conflict ? c.t("Recent inputs point in different directions.","近期輸入指向不同方向。") : c.t("Use the talk test and adjust to how you feel.","使用交談測試，並依感受調整。"),34,410,340,43,14,.regular,p.secondary)
    text(c.t("Available information","可用資訊"),20,490,300,28,19,.semibold,p.text); card(524,170,p,d); let body=unavailable ? c.t("You can still check in\nEnergy · Soreness · Stress\nReview access is optional","你仍可回報\n精神・痠痛・壓力\n檢查存取權限為選填") : conflict ? c.t("Sleep · below usual\nActivity/load · around usual\nOvernight signals · above usual","睡眠・低於平常\n活動／負荷・接近平常\n夜間訊號・高於平常") : c.t("Sleep · recent\nActivity/load · unavailable\nOvernight signals · unavailable","睡眠・近期\n活動／負荷・無法使用\n夜間訊號・無法使用"); text(body,34,544,340,124,15,.medium,p.text)
    card(715,70,p,d); text(c.t("Quick check-in remains available","仍可使用快速回報"),34,730,300,24,15,.semibold,d == .a ? p.accent:p.accent2); text(c.t("Can only maintain or lower intensity","只能維持或降低強度"),34,757,320,20,11,.medium,p.secondary); footer(c,p); nav(c,p,d)
}

func render(_ d:Direction,_ screen:Screen,_ a:Appearance,_ l:LocaleID,_ ax:Bool,_ url:URL) throws {
    let p=Palette.make(d,a), c=Copy(locale:l); let image=NSImage(size:canvas); image.lockFocus(); p.bg.setFill(); NSRect(origin:.zero,size:canvas).fill()
    switch screen { case .morning: morning(c,p,d); case .daytime: daytime(c,p,d); case .evening: evening(c,p,d); case .why: why(c,p,d); case .checkin: checkin(c,p,d,ax); case .baseline,.conflicting,.unavailable: limited(screen,c,p,d) }
    image.unlockFocus(); guard let tiff=image.tiffRepresentation,let rep=NSBitmapImageRep(data:tiff),let png=rep.representation(using:.png,properties:[:]) else { throw NSError(domain:"render",code:1) }; try png.write(to:url)
}

let fm=FileManager.default
for d in Direction.allCases {
    let root=package.appendingPathComponent("renders/direction-\(d.rawValue.uppercased())")
    try fm.createDirectory(at:root,withIntermediateDirectories:true)
    for s in Screen.allCases { try render(d,s,.light,.en,false,root.appendingPathComponent("\(s.number)-\(s.rawValue)-light-en-v0.1.png")) }
    try render(d,.morning,.dark,.en,false,root.appendingPathComponent("09-morning-dark-en-v0.1.png"))
    try render(d,.morning,.light,.zhHant,false,root.appendingPathComponent("10-morning-light-zh-Hant-v0.1.png"))
    try render(d,.why,.dark,.zhHant,false,root.appendingPathComponent("11-why-dark-zh-Hant-v0.1.png"))
    try render(d,.checkin,.light,.en,true,root.appendingPathComponent("12-checkin-ax5-light-en-v0.1.png"))
}

func writeComposite(_ inputs: [URL], columns: Int, cell: NSSize, output: URL) throws {
    let rows = Int(ceil(Double(inputs.count) / Double(columns)))
    let size = NSSize(width: cell.width * CGFloat(columns), height: cell.height * CGFloat(rows))
    let composite = NSImage(size: size); composite.lockFocus(); NSColor.hex(0xE9ECEA).setFill(); NSRect(origin:.zero,size:size).fill()
    for (i,url) in inputs.enumerated() {
        guard let im=NSImage(contentsOf:url) else { continue }; let col=i % columns, row=i / columns
        im.draw(in:NSRect(x:CGFloat(col)*cell.width,y:size.height-CGFloat(row+1)*cell.height,width:cell.width,height:cell.height),from:.zero,operation:.sourceOver,fraction:1)
    }
    composite.unlockFocus(); guard let tiff=composite.tiffRepresentation,let rep=NSBitmapImageRep(data:tiff),let png=rep.representation(using:.png,properties:[:]) else { throw NSError(domain:"composite",code:2) }; try png.write(to:output)
}
let review = package.appendingPathComponent("review"); try fm.createDirectory(at:review,withIntermediateDirectories:true)
let aRoot=package.appendingPathComponent("renders/direction-A"), bRoot=package.appendingPathComponent("renders/direction-B")
try writeComposite([aRoot.appendingPathComponent("01-morning-light-en-v0.1.png"),bRoot.appendingPathComponent("01-morning-light-en-v0.1.png")],columns:2,cell:canvas,output:review.appendingPathComponent("01-morning-A-vs-B-light-en-v0.1.png"))
let allLight = Direction.allCases.flatMap { d in Screen.allCases.map { package.appendingPathComponent("renders/direction-\(d.rawValue.uppercased())/\($0.number)-\($0.rawValue)-light-en-v0.1.png") } }
try writeComposite(allLight,columns:4,cell:NSSize(width:430,height:932),output:review.appendingPathComponent("02-all-eight-A-vs-B-contact-sheet-v0.1.png"))
print("Rendered 24 visual-direction PNGs and 2 review composites")
