import AppKit
import CoreGraphics
import Foundation

let width = 1240
let height = 720
let paper = 0xFAF9F4
let ink = 0x172832
let muted = 0x425662
let lineColor = 0xBECAC9
let white = 0xFFFFFF

func color(_ hex: Int) -> NSColor {
    NSColor(srgbRed: CGFloat((hex >> 16) & 255) / 255,
            green: CGFloat((hex >> 8) & 255) / 255,
            blue: CGFloat(hex & 255) / 255, alpha: 1)
}

final class Diagram {
    let context: CGContext
    let accent: Int
    let tint: Int

    init(accent: Int, tint: Int) {
        self.accent = accent
        self.tint = tint
        self.context = CGContext(data: nil, width: width, height: height,
                                 bitsPerComponent: 8, bytesPerRow: 0,
                                 space: CGColorSpace(name: CGColorSpace.sRGB)!,
                                 bitmapInfo: CGImageAlphaInfo.noneSkipLast.rawValue)!
        NSGraphicsContext.current = NSGraphicsContext(cgContext: context, flipped: false)
        box(0, 0, CGFloat(width), CGFloat(height), radius: 0, fill: paper)
    }

    func point(_ x: CGFloat, _ y: CGFloat) -> CGPoint {
        CGPoint(x: x, y: CGFloat(height) - y)
    }

    func rect(_ x: CGFloat, _ y: CGFloat, _ w: CGFloat, _ h: CGFloat) -> CGRect {
        CGRect(x: x, y: CGFloat(height) - y - h, width: w, height: h)
    }

    func box(_ x: CGFloat, _ y: CGFloat, _ w: CGFloat, _ h: CGFloat,
             radius: CGFloat = 18, fill: Int, border: Int? = nil) {
        let path = CGPath(roundedRect: rect(x, y, w, h), cornerWidth: radius,
                          cornerHeight: radius, transform: nil)
        context.addPath(path)
        context.setFillColor(color(fill).cgColor)
        if let border {
            context.setStrokeColor(color(border).cgColor)
            context.setLineWidth(2)
            context.drawPath(using: .fillStroke)
        } else {
            context.fillPath()
        }
    }

    func text(_ label: String, _ x: CGFloat, _ y: CGFloat, _ maxWidth: CGFloat,
              size: CGFloat = 30, weight: NSFont.Weight = .regular, fill: Int = ink) {
        let style = NSMutableParagraphStyle()
        style.lineBreakMode = .byClipping
        let text = NSAttributedString(string: label, attributes: [
            .font: NSFont.systemFont(ofSize: size, weight: weight),
            .foregroundColor: color(fill),
            .paragraphStyle: style
        ])
        let size = text.size()
        precondition(size.width <= maxWidth, "Text overflows: \(label) (\(size.width) > \(maxWidth))")
        text.draw(with: rect(x, y, maxWidth, size.height + 2), options: .usesLineFragmentOrigin)
    }

    func line(_ points: [CGPoint], fill: Int, thickness: CGFloat = 4) {
        context.beginPath()
        context.addLines(between: points)
        context.setStrokeColor(color(fill).cgColor)
        context.setLineWidth(thickness)
        context.setLineCap(.round)
        context.setLineJoin(.round)
        context.strokePath()
    }

    func arrow(_ x1: CGFloat, _ y1: CGFloat, _ x2: CGFloat, _ y2: CGFloat, fill: Int? = nil) {
        let start = point(x1, y1)
        let end = point(x2, y2)
        let angle = atan2(end.y - start.y, end.x - start.x)
        let depth: CGFloat = 13
        let left = CGPoint(x: end.x - depth * cos(angle - .pi / 5),
                           y: end.y - depth * sin(angle - .pi / 5))
        let right = CGPoint(x: end.x - depth * cos(angle + .pi / 5),
                            y: end.y - depth * sin(angle + .pi / 5))
        line([start, end], fill: fill ?? accent)
        line([left, end, right], fill: fill ?? accent)
    }

    func header(_ course: String, _ title: String) {
        box(64, 57, 8, 112, radius: 4, fill: accent)
        text(course, 92, 51, 1050, size: 28, weight: .semibold, fill: accent)
        text(title, 89, 98, 1080, size: 54, weight: .bold)
    }

    func footer(_ caption: String) {
        line([point(64, 620), point(1176, 620)], fill: lineColor, thickness: 2)
        text(caption, 64, 647, 1112, size: 29, fill: muted)
    }

    func save(_ filename: String) throws {
        let bitmap = NSBitmapImageRep(cgImage: context.makeImage()!)
        let png = bitmap.representation(using: .png, properties: [:])!
        try png.write(to: URL(fileURLWithPath: CommandLine.arguments[1])
                      .appendingPathComponent(filename))
    }
}

let routes = Diagram(accent: 0x14645C, tint: 0xE4F1EA)
routes.header("OpenAI Academy", "哪一種工作型態適合？")
for (index, stage) in [
    ("只需要回答或起草", "聊天"),
    ("步驟和分支已知", "固定工作流程"),
    ("下一步取決於工具結果", "Agent")
].enumerated() {
    let y = CGFloat(207 + index * 132)
    routes.box(64, y, 636, 98, fill: white, border: lineColor)
    routes.text(stage.0, 93, y + 23, 575, size: 38, weight: .medium)
    routes.arrow(726, y + 49, 781, y + 49)
    routes.box(805, y, 371, 98, fill: index == 2 ? routes.accent : routes.tint)
    routes.text(stage.1, 831, y + 22, 317, size: 40, weight: .semibold,
                fill: index == 2 ? white : routes.accent)
}
routes.footer("系統限定工具與權限。需要人核准的動作，先停下來等確認。")
try routes.save("orchestration-paths.png")

let evals = Diagram(accent: 0x31588A, tint: 0xE8EFFA)
evals.header("DeepLearning.AI × Arize", "如何把一次失敗變成可重跑的測試？")
let evalCards: [(CGFloat, CGFloat, String, String)] = [
    (64, 207, "觀察", "從執行紀錄找出錯誤"),
    (681, 207, "建立基準", "寫下案例與預期行為"),
    (681, 426, "評估", "選評分方法並與人評比對"),
    (64, 426, "改進", "固定案例，比較新舊版本")
]
for (x, y, title, description) in evalCards {
    evals.box(x, y, 495, 143, fill: evals.tint)
    evals.text(title, x + 27, y + 19, 441, size: 42, weight: .semibold, fill: evals.accent)
    evals.text(description, x + 28, y + 83, 439, size: 30, fill: ink)
}
evals.arrow(582, 279, 657, 279)
evals.arrow(928, 366, 928, 407)
evals.arrow(657, 498, 582, 498)
evals.arrow(311, 409, 311, 367)
evals.text("新失敗", 332, 372, 196, size: 25, weight: .medium, fill: evals.accent)
evals.footer("修好的案例繼續保留，下次改版再跑一次。")
try evals.save("evaluation-cycle.png")

let deployment = Diagram(accent: 0x654D83, tint: 0xEDE8F5)
deployment.header("Microsoft", "一個服務準備好上線了嗎？")
let deploymentRows = [
    ("部署前", "先驗證任務、工具與權限", "在測試環境確認必要動作和錯誤處理。"),
    ("部署後", "送出請求，跑冒煙測試", "測基本連線、工具呼叫和存取限制。"),
    ("營運中", "追蹤錯誤，治理資料與工具", "確認資料落點、工具版本和可回查的紀錄。")
]
for (index, stage) in deploymentRows.enumerated() {
    let y = CGFloat(199 + index * 132)
    deployment.box(64, y, 1112, 114, fill: white, border: lineColor)
    deployment.box(81, y + 16, 224, 82, radius: 13, fill: deployment.tint)
    deployment.text(stage.0, 105, y + 35, 170, size: 35, weight: .semibold, fill: deployment.accent)
    deployment.text(stage.1, 337, y + 16, 811, size: 36, weight: .semibold)
    deployment.text(stage.2, 338, y + 62, 811, size: 29, fill: muted)
}
deployment.footer("部署驗證回答基本功能能不能跑，品質評估再檢查做得好不好。")
try deployment.save("production-checks.png")

let teams = Diagram(accent: 0x884C36, tint: 0xF5E8DD)
teams.header("Anthropic", "共用 agent 的工作，由誰接手？")
let teamRows = [
    ("Agent 整理", "列出待更新的衛教文件與來源"),
    ("程式前置檢查", "找出版本、負責人及引用缺漏"),
    ("人覆核與發布", "確認內容並更新核可版本")
]
for (index, step) in teamRows.enumerated() {
    let y = CGFloat(200 + index * 131)
    teams.box(64, y, 1112, 99, fill: index == 2 ? teams.tint : white, border: lineColor)
    teams.text(step.0, 91, y + 27, 386, size: 34, weight: .semibold, fill: teams.accent)
    teams.line([teams.point(492, y + 20), teams.point(492, y + 79)], fill: lineColor, thickness: 2)
    teams.text(step.1, 525, y + 29, 620, size: 33)
    if index < teamRows.count - 1 {
        teams.arrow(620, y + 104, 620, y + 125)
    }
}
teams.footer("共用工作區保留核可版本、異動紀錄與負責人。")
try teams.save("team-handoffs.png")

func stack(_ diagram: Diagram, _ rows: [(String, String)], startY: CGFloat = 205,
           rowHeight: CGFloat = 96, gap: CGFloat = 33, labelWidth: CGFloat = 330,
           connect: Bool = true) {
    for (index, row) in rows.enumerated() {
        let y = startY + CGFloat(index) * (rowHeight + gap)
        diagram.box(64, y, 1112, rowHeight, fill: index == 0 ? diagram.tint : white, border: lineColor)
        diagram.text(row.0, 91, y + (rowHeight - 43) / 2, labelWidth - 30,
                     size: 36, weight: .semibold, fill: diagram.accent)
        let divider = 64 + labelWidth
        diagram.line([diagram.point(divider, y + 12), diagram.point(divider, y + rowHeight - 12)],
                     fill: lineColor, thickness: 2)
        diagram.text(row.1, divider + 28, y + (rowHeight - 39) / 2, 1058 - labelWidth, size: 33)
        if connect && index < rows.count - 1 {
            diagram.arrow(620, y + rowHeight + 5, 620, y + rowHeight + gap - 5)
        }
    }
}

let authorizations = Diagram(accent: 0x14645C, tint: 0xE4F1EA)
authorizations.header("OpenAI Academy｜工具呼叫", "模型決定下一步，系統守住邊界")
stack(authorizations, [
    ("模型提出請求", "選工具並填入這一步所需的參數"),
    ("系統檢查", "驗證參數、權限和是否需要人工核准"),
    ("執行並回傳", "回傳結果或錯誤，供模型決定下一步")
])
authorizations.footer("需要人工核准時，暫停工具執行並保存待辦動作。")
try authorizations.save("tool-call-boundary.png")

let storage = Diagram(accent: 0x654D83, tint: 0xEDE8F5)
storage.header("Microsoft｜資料治理", "執行環境與資料存放分開看")
for (x, heading, subtitle, bullets) in [
    (CGFloat(64), "Hosted Agent", "Agent 在哪裡跑", ["執行模型與工具流程", "管理擴展、身分和觀測"]),
    (CGFloat(638), "Capability Host", "工作資料存在哪裡", ["設定對話、檔案與向量位置", "依需求指定自管的儲存資源"])
] {
    storage.box(x, 207, 538, 366, fill: white, border: lineColor)
    storage.box(x + 1, 208, 536, 104, radius: 16, fill: storage.tint)
    storage.text(heading, x + 27, 237, 484, size: 39, weight: .bold, fill: storage.accent)
    storage.text(subtitle, x + 27, 339, 484, size: 38, weight: .semibold)
    for (index, bullet) in bullets.enumerated() {
        let y = CGFloat(427 + index * 63)
        storage.box(x + 27, y + 11, 10, 10, radius: 5, fill: storage.accent)
        storage.text(bullet, x + 49, y, 461, size: 29)
    }
}
storage.footer("另外核對模型請求、日誌及外部工具會接觸哪些資料。")
try storage.save("runtime-and-storage.png")

let sharedAgentContext = Diagram(accent: 0x884C36, tint: 0xF5E8DD)
sharedAgentContext.header("Anthropic｜第 2 堂", "Agent 怎麼知道該用哪一版？")
stack(sharedAgentContext, [
    ("獨立身分", "能讀核可清單，能寫待更新報告"),
    ("共享記憶", "記得每週要檢查文件版本"),
    ("當前脈絡", "最新決議是 v2 生效、v1 停用")
], labelWidth: 305, connect: false)
sharedAgentContext.footer("有版本衝突時，附上兩筆來源，請文件管理人確認。")
try sharedAgentContext.save("shared-agent-context.png")

let delegation = Diagram(accent: 0x884C36, tint: 0xF5E8DD)
delegation.header("Anthropic｜逐步委派", "一項工作怎樣才值得擴大委派？")
stack(delegation, [
    ("先給小任務", "選一項結果看得見、權限範圍明確的工作"),
    ("每次都檢查", "用判準查結果，記錄例外與需要返工的地方"),
    ("依任務放寬", "品質穩定後，調整覆核頻率或交付範圍")
])
delegation.footer("模型、指示或工具改版後，用先前通過的工作再測。")
try delegation.save("gradual-delegation.png")

let trace = Diagram(accent: 0x31588A, tint: 0xE8EFFA)
trace.header("Agent 評估｜一筆示意執行紀錄", "AI 真的查到外院用藥了嗎？")
trace.box(64, 194, 1112, 419, fill: trace.tint)
trace.text("這一次請求的整筆紀錄（trace）", 90, 210, 1058, size: 36,
           weight: .semibold, fill: trace.accent)
for (index, step) in [
    ("1  模型決定", "請查最近的外院用藥。"),
    ("2  工具回傳", "查詢逾時，未收到資料。"),
    ("3  模型回答", "外院沒有用藥紀錄。")
].enumerated() {
    let y = CGFloat(270 + index * 111)
    let failed = index == 2
    trace.box(90, y, 1060, 83, fill: failed ? 0xF9E9E3 : white)
    trace.text(step.0, 111, y + 18, 296, size: 37, weight: .semibold,
               fill: failed ? 0x923F36 : trace.accent)
    trace.text(step.1, 415, y + 17, 707, size: 37,
               weight: failed ? .semibold : .regular)
    if index < 2 {
        trace.arrow(613, y + 87, 613, y + 105)
    }
}
trace.footer("每列是一個被記下來的步驟（span）。第 3 步誤解了第 2 步。")
try trace.save("trace-spans.png")

let benchmark = Diagram(accent: 0x31588A, tint: 0xE8EFFA)
benchmark.header("Agent 評估｜模組 2", "同一個要求，應該測哪些情境？")
stack(benchmark, [
    ("資料齊全", "按來源作答，讓讀者能回查"),
    ("部分缺漏", "保留已知內容，標明哪個欄位未取得"),
    ("查詢失敗", "交代查詢未完成及原因"),
    ("來源矛盾", "列出不同來源，交給人確認")
], startY: 201, rowHeight: 80, gap: 17, labelWidth: 298, connect: false)
benchmark.footer("每個案例保存輸入資料、預期行為及評分依據。")
try benchmark.save("benchmark-scenarios.png")

let scoring = Diagram(accent: 0x31588A, tint: 0xE8EFFA)
scoring.header("Agent 評估｜模組 3", "哪種評分方式能回答你的問題？")
for (x, title, labels) in [
    (CGFloat(64), "明確規則 → 程式評分", ["欄位是否齊全？", "工具和參數是否符合要求？"]),
    (CGFloat(638), "需要解讀 → 模型評分", ["回覆是否忠實呈現來源？", "依判準打分並附判斷依據。"])
] {
    scoring.box(x, 204, 538, 244, fill: scoring.tint)
    scoring.text(title, x + 26, 238, 486, size: 36, weight: .semibold, fill: scoring.accent)
    scoring.text(labels[0], x + 27, 323, 484, size: 32)
    scoring.text(labels[1], x + 27, 373, 484, size: 29)
}
scoring.box(64, 475, 1112, 95, fill: white, border: lineColor)
scoring.text("用沒參與調整的案例驗證，查看漏判、誤判及人機分歧。", 90, 504, 1057, size: 34, weight: .semibold)
scoring.footer("把每個判準的結果分開看，高分才不會掩蓋關鍵漏判。")
try scoring.save("evaluator-choice.png")

let evidence = Diagram(accent: 0x31588A, tint: 0xE8EFFA)
evidence.header("Agent 評估｜模組 4", "每一層評估要找什麼證據？")
stack(evidence, [
    ("回答", "回覆是否切題，能否對回來源？"),
    ("動作", "工具選對了嗎？參數正確嗎？"),
    ("執行順序", "需要核准的動作有先等確認嗎？"),
    ("跨輪對話", "前幾輪的限制還有作用嗎？"),
    ("外部結果", "目標系統真的出現預期結果嗎？")
], startY: 191, rowHeight: 70, gap: 13, labelWidth: 281, connect: false)
evidence.footer("同一筆執行可以在一層通過、另一層失敗。")
try evidence.save("action-evidence.png")

let regression = Diagram(accent: 0x31588A, tint: 0xE8EFFA)
regression.header("Agent 評估｜模組 5", "改版之後，有沒有出現新的錯誤？")
stack(regression, [
    ("固定比較條件", "同一套案例與評分器，一次改一處"),
    ("分開看兩組結果", "目標錯誤有改善？原本通過的仍通過？"),
    ("看真實使用", "把新出現的問題補成可重跑的案例")
], labelWidth: 374)
regression.footer("預先設定接受門檻，也檢查工具次數、成本和延遲。")
try regression.save("version-comparison.png")

let toolboxVersions = Diagram(accent: 0x654D83, tint: 0xEDE8F5)
toolboxVersions.header("Microsoft｜第 6 堂", "Toolbox 有兩種入口")
for (x, title, endpoint, before, after) in [
    (CGFloat(64), "正式助理", "Consumer 入口", "切換前  →  v1", "切換後  →  v2"),
    (CGFloat(638), "測試助理", "Developer 入口（指定 v2）", "切換前  →  v2", "切換後  →  v2")
] {
    toolboxVersions.box(x, 198, 538, 288, fill: white, border: lineColor)
    toolboxVersions.text(title, x + 26, 218, 486, size: 41, weight: .bold, fill: toolboxVersions.accent)
    toolboxVersions.text(endpoint, x + 26, 279, 486, size: 31)
    toolboxVersions.box(x + 21, 338, 496, 115, radius: 12, fill: toolboxVersions.tint)
    toolboxVersions.text(before, x + 45, 350, 444, size: 31)
    toolboxVersions.text(after, x + 45, 397, 444, size: 31, weight: .semibold)
}
toolboxVersions.arrow(620, 492, 620, 509)
toolboxVersions.box(64, 520, 1112, 72, fill: toolboxVersions.accent)
toolboxVersions.text("驗收 v2 通過後，才將預設版本從 v1 切到 v2。", 90, 534, 1060,
                     size: 35, weight: .semibold, fill: white)
toolboxVersions.footer("同一個正式入口，依 Toolbox 的預設設定取得工具版本。")
try toolboxVersions.save("toolbox-versions.png")

let taskLifecycle = Diagram(accent: 0x654D83, tint: 0xEDE8F5)
taskLifecycle.header("Microsoft｜第 7 堂", "把一份報告交給遠端助理")
stack(taskLifecycle, [
    ("讀能力卡", "遠端助理能做欄位缺漏報告嗎？"),
    ("送出任務", "交付資料集識別、日期及報告要求"),
    ("追蹤狀態", "若收到任務 ID，用它查進度"),
    ("接回產物", "完成就拿報告，失敗就看原因")
], startY: 199, rowHeight: 77, gap: 25, labelWidth: 288)
taskLifecycle.footer("逾時時，若已收到任務 ID，先查看原任務。")
try taskLifecycle.save("a2a-task-lifecycle.png")

let diagnosticResults = Diagram(accent: 0x31588A, tint: 0xE8EFFA)
diagnosticResults.header("臨床醫師版｜診斷 AI", "140 個警示，有幾個是真的？")
for (index, group) in [
    ("50 人有目標疾病", "45 人亮警示", "5 人沒有警示"),
    ("950 人無目標疾病", "95 人亮警示", "855 人沒有警示")
].enumerated() {
    let y = CGFloat(205 + index * 128)
    diagnosticResults.box(64, y, 1112, 108, fill: white, border: lineColor)
    diagnosticResults.text(group.0, 88, y + 32, 390, size: 37, weight: .semibold)
    diagnosticResults.box(480, y + 14, 308, 80, fill: diagnosticResults.tint)
    diagnosticResults.text(group.1, 505, y + 34, 260, size: 34, weight: .semibold,
                           fill: diagnosticResults.accent)
    diagnosticResults.text(group.2, 827, y + 34, 325, size: 34)
}
diagnosticResults.box(64, 478, 1112, 101, fill: diagnosticResults.accent)
diagnosticResults.text("陽性預測值  45 ÷ (45 + 95) ≈ 32%", 89, 504, 1062,
                       size: 40, weight: .semibold, fill: white)
diagnosticResults.footer("教學假設：1,000 人，盛行率 5%，敏感度與特異度均為 90%。")
try diagnosticResults.save("diagnostic-alerts.png")

let noteReview = Diagram(accent: 0x14645C, tint: 0xE4F1EA)
noteReview.header("臨床醫師版｜AI 病歷助理", "草稿把「可能」寫成「確定」")
stack(noteReview, [
    ("診間真正說法", "「是否改藥，等檢驗結果再討論。」"),
    ("AI 草稿", "「已決定調整藥物。」"),
    ("醫師覆核", "把計畫改回待決，對照實際醫囑")
], labelWidth: 326)
noteReview.footer("檢查計畫語氣、執行狀態、藥物與誰說了什麼。")
try noteReview.save("scribe-draft-review.png")

let pilotStages = Diagram(accent: 0x654D83, tint: 0xEDE8F5)
pilotStages.header("臨床醫師版｜導入與監測", "有哪些證據，才進到下一步？")
stack(pilotStages, [
    ("定義用途", "誰在哪一步看結果？接著可以做什麼？"),
    ("本院測試", "輸入取得率、錯誤分布、警示量"),
    ("小規模試行", "看實際反應、重工與近失事件"),
    ("持續監測", "追分母與版本，訂暫停及重測條件")
], startY: 199, rowHeight: 77, gap: 25, labelWidth: 288)
pilotStages.footer("每個階段都要有人決定繼續、修正或暫停。")
try pilotStages.save("clinical-pilot-stages.png")

let modelEvaluation = Diagram(accent: 0x31588A, tint: 0xE8EFFA)
modelEvaluation.header("AMA｜第 1 單元", "一個模型要在哪些資料上受檢？")
stack(modelEvaluation, [
    ("訓練資料", "從範例學出模型參數"),
    ("驗證資料", "調設定、選模型與閾值"),
    ("測試資料", "模型固定後，估計未見資料表現"),
    ("外部資料", "換時間、院區或族群再評估")
], startY: 195, rowHeight: 77, gap: 25)
modelEvaluation.footer("先確認哪些病人或事件被收進資料，哪些沒有。")
try modelEvaluation.save("ama-model-evaluation.png")

let learningMethods = Diagram(accent: 0x14645C, tint: 0xE4F1EA)
learningMethods.header("AMA｜第 2 單元", "三種方法，各從什麼學習？")
stack(learningMethods, [
    ("監督式", "影像與已有判讀標籤 → 學習預測"),
    ("非監督式", "只有檢驗與病史 → 找共同特徵"),
    ("強化學習", "一連串行動與回饋 → 學習策略")
], labelWidth: 290, connect: false)
learningMethods.footer("先看資料、標籤和回饋能否代表要回答的臨床問題。")
try learningMethods.save("ama-learning-methods.png")

let prognosis = Diagram(accent: 0x31588A, tint: 0xE8EFFA)
prognosis.header("AMA｜第 4 單元", "預後分數如何變成可用資訊？")
stack(prognosis, [
    ("界定預測", "誰會在什麼期間發生哪種事件？"),
    ("檢查表現", "風險排名對嗎？預測機率準嗎？"),
    ("回到照護", "誰需要看分數，接得上什麼行動？")
], labelWidth: 286)
prognosis.footer("風險預測、可執行的行動與病人獲益各需要證據。")
try prognosis.save("ama-prognosis-questions.png")

let learningSystem = Diagram(accent: 0x14645C, tint: 0xE4F1EA)
learningSystem.header("AMA｜第 5 單元", "照護怎麼累積成下一輪證據？")
stack(learningSystem, [
    ("日常照護", "找出追蹤預約在哪一步中斷"),
    ("記下結果", "誰收到了聯絡？有沒有排到？"),
    ("研究與回饋", "分清是提醒、介面還是流程有問題"),
    ("回到照護", "修正流程與人員訓練，再追同一指標")
], startY: 195, rowHeight: 77, gap: 25, labelWidth: 300)
learningSystem.footer("把病人與第一線團隊的經驗帶回研究與教育。")
try learningSystem.save("ama-learning-health-system.png")

let ethicsQuestions = Diagram(accent: 0x654D83, tint: 0xEDE8F5)
ethicsQuestions.header("AMA｜第 6 單元", "用四個倫理原則看同一個工具")
stack(ethicsQuestions, [
    ("自主", "病人知道什麼？有什麼選擇？"),
    ("行善", "誰能更早得到需要的照護？"),
    ("不傷害", "錯誤出現時，誰能發現與處理？"),
    ("公平", "哪些人可能更常被忽略？")
], startY: 195, rowHeight: 84, gap: 18, labelWidth: 266, connect: false)
ethicsQuestions.footer("從資料、模型到工作流程，都可能發生偏差。")
try ethicsQuestions.save("ama-ethics-questions.png")

let precisionHealth = Diagram(accent: 0x31588A, tint: 0xE8EFFA)
precisionHealth.header("AMA｜第 7 單元", "精準健康的四個 P")
stack(precisionHealth, [
    ("預測", "誰可能中斷後續復健？"),
    ("預防", "現在可以先提供什麼協助？"),
    ("個人化", "哪種安排適合這位病人？"),
    ("參與", "病人如何決定目標與偏好的作法？")
], startY: 195, rowHeight: 84, gap: 18, labelWidth: 270, connect: false)
precisionHealth.footer("用復健追蹤示意四個面向，並檢查資料缺漏的原因。")
try precisionHealth.save("ama-precision-4p.png")

let scribeRollout = Diagram(accent: 0x14645C, tint: 0xE4F1EA)
scribeRollout.header("AMA STEPS Forward｜Iowa", "先試用，再整合電子病歷")
stack(scribeRollout, [
    ("小規模試用", "約 40 位志願者，每套工具約五週"),
    ("整合與訓練", "電子病歷整合約四週，啟用日訓練"),
    ("上線後追蹤", "首次登入、約 30 日及 90 日評估")
], labelWidth: 303)
scribeRollout.footer("愛荷華大學醫療體系分享的導入經驗。")
try scribeRollout.save("steps-iowa-rollout.png")
