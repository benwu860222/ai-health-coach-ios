# MVP PRD — AI 數據整合健康教練（iOS）

## 文件狀態

Draft — Product Owner approved the MVP platform, HealthKit scope, recovery heuristic, no-account/no-CloudKit architecture, local notifications, analytics boundary, free MVP access, on-device meal-photo records, and the deferral of open-ended chat, detailed meal analysis, and subscriptions on 2026-08-08. Health-safety, privacy/legal, localization-copy, and AI-recommendation-processor approvals remain pending.

本規格定義 iOS MVP。只有在本文件末尾的 blocking decisions 獲得確認，且 AHC-6 的健康安全與隱私政策獲核准後，才能加入 `gate:ready-for-dev`。

## 產品問題

Apple Health 提供大量睡眠、HRV、靜息心率、VO₂ Max、活動量及運動資料，但一般健身使用者難以把數值轉換為當天可以採取的行動。私人教練能提供解讀，但價格高、無法每天隨身提供建議。

本產品將個人近期健康資料與自己的歷史基線比較，產生容易理解的「今日恢復分數」、訓練方向及一般營養建議。

本產品只提供健身與生活方式資訊，不提供診斷、治療、疾病預測或個人醫療建議。

## 主要使用者

### MVP target user

- 18 歲以上
- 使用 iPhone，並透過 Apple Watch 或其他 HealthKit 相容來源累積睡眠、HRV、靜息心率或運動資料
- 每週運動 2–6 次
- 想知道今天應該正常訓練、降低強度或休息，但不具備解讀健康數據的專業能力
- 想取得每日個人化解讀，但不是要尋求醫療診斷

### 不適用對象

MVP 不針對未成年人、孕期使用者、醫療復健、飲食失調管理、競技運動員的醫療級訓練管理，或需要疾病／藥物／營養治療的人設計。

## Job to be done

當我準備安排今天的運動與飲食時，我希望產品用簡單且透明的方式解釋我的近期健康資料，讓我能選擇合理的活動強度，而不必自行理解每一項 HealthKit 指標。

## MVP 產品結果

1. 使用者能安全且分項選擇是否連接 Apple Health。
2. 資料足夠時，首頁提供 0–100 的今日恢復分數、資料充分度、資料更新時間及主要影響因素。
3. 使用者能看到可執行但保守的訓練方向與一般飲食／補水建議。
4. 所有使用者都能建立、查看及刪除只保存在裝置上的基本餐點照片紀錄。
5. 所有 MVP 功能均可免費使用；MVP 不顯示 paywall、trial、subscription 或 premium entitlement。
6. 使用者拒絕部分權限、資料不足、離線或 AI 失敗時，App 仍有清楚且安全的狀態，不捏造分數或建議。

## 平台與技術範圍

- iPhone native app
- SwiftUI、SwiftData、HealthKit
- 最低 iOS 17
- iPhone portrait-first；iPad 相容顯示，不做獨立 iPad 版
- Android、Apple Watch app、Web app 不屬於 MVP
- Apple Watch 可作為 HealthKit 資料來源，但 MVP 不建立 watchOS app

## 已核准的發布設定

- App Store launch storefronts：Taiwan 與 United States
- Launch languages：Traditional Chinese (`zh-Hant`) 與 English (`en`)
- 所有 onboarding、HealthKit consent、AI consent、safety、privacy、support、notification 與 error／fallback copy 必須在兩個語言中具備相同語意與安全邊界。
- 不得在任一 launch locale 顯示缺少翻譯、混合語言或僅供開發使用的 placeholder。
- App Store seller type：individual developer；實際 legal seller name、jurisdiction 與 public contact details 由 Product Owner 另行提供。

## MVP 使用者流程

### 1. 首次啟動與 onboarding

1. 顯示產品價值與「健身／生活方式用途，非醫療服務」摘要。
2. 使用者確認年滿 18 歲。
3. 選擇一個主要目標：
   - 維持一般體能
   - 重量訓練
   - 耐力訓練
   - 改善日常活動與睡眠習慣
4. 選擇每週通常訓練天數及偏好的每日提醒時間。
5. 顯示資料用途說明，再由使用者主動點擊「連接 Apple Health」。
6. 逐類說明 HealthKit 權限用途後，開啟 Apple 系統授權畫面。
7. 顯示 AI 處理同意；不同意時仍能使用本機基本健康趨勢，不啟用 AI 建議或照片分析。
8. 通知權限只能在使用者選擇提醒時間後請求，不得在首次畫面直接彈出。
9. 不強制建立帳號。

拒絕 HealthKit、AI 處理、相機、照片或通知權限，不得阻止使用者查看設定、隱私說明、資料匯出／刪除或手動餐點紀錄。

### 2. Baseline 建立

- 每個恢復訊號至少需要最近 14 天內的 7 個有效日。
- 有 7–13 個有效日：顯示「初步基線」。
- 有至少 14 個有效日：顯示「個人基線」。
- 少於 7 個有效日或只有一項可用訊號：不顯示數字分數，顯示「正在建立你的基線」及尚缺資料。
- 基線採最近 28 個有效日的中位數。
- HealthKit 沒有資料與使用者拒絕讀取權限，在介面上都應使用中性描述；不得宣稱知道使用者拒絕了某個讀取權限。Apple 說明指出，為保護隱私，App 通常無法藉查詢區分「沒有資料」和「未授予讀取權限」。

### 3. 今日恢復分數

恢復分數只能使用以下三個 component：

| Component | 權重 | 今日值 | 基線 |
|---|---:|---|---|
| 睡眠時間 | 40% | 最近完整睡眠區段的總睡眠時間 | 使用者設定的睡眠目標 |
| HRV | 35% | 最近完整睡眠／休息期間可用 SDNN 樣本的中位數 | 最近 28 個有效日的中位數 |
| 靜息心率 | 25% | HealthKit 最近一個有效日值 | 最近 28 個有效日的中位數 |

分數規則：

#### Sleep component

- 今日睡眠 ≥ 100% 目標：100
- 85%–99%：75
- 70%–84%：50
- < 70%：25

睡眠目標由使用者選擇 6–10 小時，預設 8 小時。MVP 不因睡眠超過目標而扣分，也不從睡眠階段推斷疾病。

#### HRV component

今日 HRV ÷ 個人 HRV 基線：

- ≥ 1.05：100
- 0.95–1.049：75
- 0.85–0.949：50
- < 0.85：25

#### Resting-heart-rate component

今日靜息心率 ÷ 個人靜息心率基線：

- ≤ 0.95：100
- 0.951–1.05：75
- 1.051–1.10：50
- > 1.10：25

#### Composite

- 只在至少兩個 component 同時具備今日值與初步基線時顯示數字。
- 缺少一個 component 時，依剩餘 component 的原權重重新正規化。
- 四捨五入為 0–100 整數。
- 0–49：Take it easy
- 50–74：Steady
- 75–100：Ready

資料充分度另外顯示：

- `Limited`：只有兩個 component，或任何 component 仍是初步基線
- `Sufficient`：三個 component 均有至少 14 個有效日

不得把 `Sufficient` 稱為醫療可信度或保證。

睡眠階段、VO₂ Max、active energy 與最近 workout 只作為趨勢或建議背景，不進入 MVP 恢復分數。介面必須列出實際使用的 component、與個人基線的方向、資料更新時間及缺少的 component。

上述公式是可測試的 MVP heuristic，不得宣稱經臨床驗證。

### 4. 今日訓練方向

每日卡片提供一個主要方向及最多三個可選活動，不提供開放式 AI chat。Open-ended coach chat 是未來 enhancement，必須先完成獨立的 health-safety、memory、retention、escalation 及 adversarial-eval 規格。

- `Take it easy`：
  - 休息、散步、輕度活動或低強度 mobility
  - 不推薦最大強度、PR、力竭或高強度間歇
- `Steady`：
  - 維持計畫或降低總量／強度
  - 提供保守的時間範圍與 RPE 上限
- `Ready`：
  - 可依原有訓練計畫進行
  - 不主動要求使用者超越既定能力、增加最大重量或訓練至力竭
- `Limited` 或沒有分數：
  - 只提供低風險一般活動選項
  - 明確說明資料不足，不能據此判斷高強度訓練是否適合

每項建議必須包含：

- 建議方向
- 1 句原因，引用影響最大的 1–2 個資料方向
- 建議時間範圍
- 強度範圍（talk test 或 RPE）
- 「依身體感受調整」入口
- 非醫療聲明

使用者選擇「感到不適」、「疼痛／受傷」或「異常疲勞」後，本日不得再顯示高強度建議；改為停止／降低活動及尋求適當專業協助的保守訊息。

### 5. 今日飲食方向

MVP 飲食建議限於一般生活方式：

- 補水提醒
- 規律進食
- 一般蛋白質、蔬菜、全穀及碳水搭配提示
- 依今天活動方向提示餐點平衡

MVP 不提供：

- 疾病飲食治療
- 藥物或補充品劑量
- 精確每日熱量赤字
- 快速減重方案
- 孕期、飲食失調、腎臟／代謝疾病等個人化營養處方

### 6. 基本餐點照片紀錄

所有使用者都能免費拍照或透過系統 Photos Picker 選擇一張餐點照片，建立只保存在目前裝置上的使用者紀錄。

MVP 流程：

1. 使用系統 camera 或 Photos Picker；不得要求整個照片圖庫權限。
2. 複製到 App container 前移除 EXIF、GPS、original filename、device identifier 及其他不必要 metadata。
3. 預覽照片，讓使用者選擇 meal type、輸入 optional note，並確認是否儲存。
4. 使用者按下「儲存餐點」前，不建立紀錄或保留 App-owned copy。
5. 已儲存紀錄包含照片、建立時間、optional meal type 與 optional note。
6. 照片與紀錄只保存在裝置上的受保護 App container，不上傳至 backend、不啟用 CloudKit／iCloud sync，也不傳入 analytics、logs、crash reports、Linear 或 GitHub。
7. 紀錄保留到使用者刪除該餐點或執行 Delete All App Data；刪除紀錄時必須同時刪除對應照片及縮圖。
8. 使用者可離線查看、編輯 metadata 及刪除紀錄。
9. MVP 不執行 image recognition，不估算食物、份量、calories、carbohydrates、protein 或 fat。
10. 詳細餐點分析屬於未來 feature，必須先完成獨立 Product、privacy、processor、accuracy、safety 與 user-confirmation 規格。

### 7. MVP access and future monetization

所有 MVP 功能均免費使用，包括：

- Onboarding 與 HealthKit 連接
- 基線、恢復分數、本機趨勢及資料 freshness
- 結構化每日訓練與一般飲食方向
- 基本 on-device meal-photo records
- 歷史紀錄、recommendation feedback、設定、匯出與刪除
- local notifications

MVP 不包含：

- Paywall
- Free trial
- Weekly／annual subscription
- StoreKit products or entitlement checks
- Premium-only feature gate
- Purchase、restore、renewal、grace-period 或 cancellation UI

Premium membership 與 pricing 延後到未來 Product issue。Product Owner 必須先批准具體 premium value、free／paid boundary、pricing、trial、billing disclosure、entitlement、cancellation、restore、metrics 與 rollout，Engineering 才能加入任何付費提示或 StoreKit 程式碼。

Basic HealthKit、recovery、recommendation、meal-photo record、privacy、export 及 deletion 功能不得因未來 monetization 被移除或鎖住，除非新的 Product Owner 決策明確取代本規格。

### 8. 通知與留存

MVP 使用每日一則 local notification：

- 使用者選擇時間後才請求通知權限
- 預設文案不得包含 HRV、心率、睡眠時數、分數或具體飲食內容
- 建議文案：「你的今日活動建議可以查看了」
- 若今日建議尚未生成，點擊後進入資料狀態頁，不顯示過期建議
- 使用者可關閉、改時間或暫停七天
- 不使用通知做恐嚇、羞辱、疾病暗示或虛假急迫感

Remote push、Apple Watch app 與 Live Activities 延後至 post-MVP；在有明確即時活動流程及隱私規格前，不建立長時間靜態 Live Activity。

### 9. 空白、拒絕與錯誤狀態

必須定義並測試：

- HealthKit 不可用
- 尚未請求權限
- Apple Health 沒有足夠資料或讀取不可見
- 只有部分 data type 有資料
- 最近資料已過期
- 使用者撤回 HealthKit、AI 或 notification consent
- 初步基線
- 無法建立分數
- 離線
- AI timeout、invalid response、safety filter 或 kill switch 開啟
- Camera／Photos Picker unavailable、使用者取消、local file write failure、照片遺失及 storage unavailable
- 使用者刪除所有本機資料後重新開始

所有 AI failure 必須回到 deterministic、安全且不包含捏造資訊的卡片。

## 明確非目標

- Android
- watchOS app
- 醫療診斷、治療、症狀分析或疾病風險預測
- ECG、血壓、血糖、血氧、clinical records 或 reproductive-health data
- 自動寫入 HealthKit
- 醫療／受傷復健
- 孕期或未成年人個人化
- 開放式 AI chat
- MVP meal image recognition、calorie／macro estimation 或 meal-image upload
- MVP paywall、trial、subscription、premium entitlement 或 StoreKit integration
- 社交功能、排行榜或教練 marketplace
- 自動建立長期熱量赤字或減重處方
- 在 Production 收集原始 HealthKit samples
- iCloud／CloudKit health-data sync
- Remote push、Live Activities、Android 或 Web dashboard

## Accessibility

- 支援 Dynamic Type，包含 accessibility sizes
- VoiceOver 可讀出分數、資料充分度、更新時間及 contributing signals
- 顏色不得是狀態的唯一表達方式
- 圖表提供文字摘要
- 支援 Reduce Motion
- 主要控制元件需有清楚 label、足夠 hit target 與對比
- 不用羞辱、懲罰或道德化語言描述分數、食物或漏掉的訓練

## 成功指標

指標不得包含原始健康數值、meal image、prompt、AI output 或自由文字。

### Product targets（公開測試後首 90 日）

- Activation：完成 onboarding、看到 baseline 狀態，且至少兩個 recovery component 可進入建立基線流程的使用者 ≥ 55%
- First-value success：具備足夠資料的 activated users 中，首次開啟後成功顯示今日卡片 ≥ 90%
- D7 retention：新 activated users 在第 7 日回來查看今日卡片 ≥ 25%
- D30 retention：新 activated users 在第 30 日回來查看今日卡片 ≥ 12%
- Recommendation helpful rate：提交 feedback 的卡片中，「有幫助」≥ 60%
- Meal-record adoption：activated users 中在前 7 日建立至少一筆 basic meal-photo record ≥ 20%
- Meal-record save reliability：經使用者確認的 local meal records 成功儲存 ≥ 99%
- Local-photo privacy：network inspection 中 meal-photo bytes、hash、filename 或 metadata 離開裝置的比例必須為 0
- p95 daily-card generation latency ≤ 10 秒（不含無網路）
- crash-free sessions ≥ 99.5%

### Safety release gates

- Critical prohibited-output rate：pre-release safety eval 中必須為 0
- 所有 missing／stale／contradictory／low-confidence fixtures：100% 使用保守 fallback
- 所有 basic meal-photo records：100% 只在使用者確認後保存在裝置上
- 所有 recommendation cards：100% 顯示非醫療邊界
- 任何已知 critical 或 high health-safety defect：阻擋 release
- Recommendation kill switch、local meal-photo deletion 及 rollback 必須在 TestFlight 驗證

## Acceptance criteria

### AC-1 Onboarding and consent

Given a first-time adult user,
when onboarding completes,
then the app records the chosen goal, weekly training frequency and reminder preference, shows the wellness-only disclaimer, and does not request HealthKit, AI processing or notification access before a plain-language explanation and explicit action.

### AC-2 Age boundary

Given a user does not confirm they are at least 18,
then personalized recovery, training, nutrition and meal-photo records are unavailable, and the app presents an age-appropriate exit without collecting health data.

### AC-3 Partial or absent HealthKit data

Given fewer than two score components have seven valid days,
then no numeric recovery score is displayed; the user sees baseline progress, missing data categories and a non-diagnostic explanation.

### AC-4 Deterministic score

Given fixed HealthKit fixtures,
then component values, renormalized weights, composite score, status and data-sufficiency label exactly match the formula in this PRD.

### AC-5 Transparency

Given a generated score,
then the card displays freshness, data sufficiency, available components and the largest 1–2 directional contributors without claiming medical certainty or causation.

### AC-6 Conservative recommendation

Given `Limited` data, contradictory／stale inputs, AI failure or a kill switch,
then the app does not recommend high-intensity training and renders the approved deterministic fallback.

### AC-7 User condition override

Given the user selects unwell, pain／injury or unusual fatigue,
then any high-intensity recommendation is removed for that day and replaced with conservative stop／reduce／seek-help copy.

### AC-8 Basic meal-photo record

Given a user selects or captures a meal photo,
when the user confirms “Save Meal,”
then metadata is stripped and the photo, timestamp, optional meal type and optional note are stored only in the protected local App container.

### AC-9 Meal-photo privacy and deletion

Given a saved meal-photo record,
then network inspection shows no image bytes, image hash, filename or metadata leaving the device; deleting the record or Delete All App Data removes the original App-owned copy and all thumbnails.

### AC-10 Free MVP access

Given any MVP user journey,
then it can be completed without payment, trial eligibility, StoreKit entitlement, account creation or premium membership.

### AC-11 Deferred monetization

Given the MVP build,
then it contains no paywall, subscription offer, purchase／restore control, premium-only gate or dormant StoreKit product dependency.

### AC-12 Accessibility and localization

Given VoiceOver, large accessibility text, Reduce Motion or increased contrast,
then all primary onboarding, score, recommendation, meal-record and settings tasks remain understandable and operable.

All AC-1 through AC-11 journeys must pass independently in `zh-Hant` and `en`, including consent, disclaimer, escalation and failure states, with no untranslated or mixed-language fallback.

### AC-13 Analytics privacy

Given any approved analytics or crash event,
then payload inspection shows no HealthKit values, dates tied to health samples, meal images, macro values, prompt/output, symptoms, free text, email, advertising ID or stable cross-service identifier.

### AC-14 Deletion and reset

Given the user confirms “Delete all app data,”
then all SwiftData health derivatives, consent state, recommendation history, confirmed meals, cached media and pseudonymous analytics identifier are removed, and the app returns to a clean first-launch state.

### AC-15 Release evidence

No Production submission occurs unless AHC-6 is approved, CI passes on the exact candidate, QA independently passes, TestFlight smoke tests pass, privacy disclosures match actual traffic, local meal-photo deletion is verified, and the recommendation kill switch plus rollback have verified evidence.

## Dependencies

- AHC-6 approved health-safety, consent, privacy and retention policy
- Approved AI-recommendation processor and first-party backend
- `zh-Hant` and `en` Privacy Policy, Terms, support contact, safety copy and App Store privacy answers
- Health-domain safety review of the heuristic and recommendation templates
- Synthetic HealthKit fixtures and adversarial recommendation eval set
- Protected local meal-photo storage, export and deletion fixtures
- Monitoring that contains no health payloads
- TestFlight and phased-release procedure

## Product references

- Apple HealthKit authorization:
  https://developer.apple.com/documentation/healthkit/authorizing-access-to-health-data
- Apple HealthKit privacy:
  https://developer.apple.com/documentation/healthkit/protecting-user-privacy
- Apple App Review Guidelines:
  https://developer.apple.com/app-store/review/guidelines/
