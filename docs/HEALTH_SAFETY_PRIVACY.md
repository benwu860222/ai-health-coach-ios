# Health-safety, privacy, consent and data-retention policy

## 文件狀態

Draft — Product Owner approved Taiwan and United States launch storefronts, Traditional Chinese and English launch languages, and an individual-developer App Store seller type on 2026-08-08. Privacy/legal, contact and AI-processor approvals remain pending.

本文件是 MVP 的產品與工程政策，不是正式對外 Privacy Policy，也不取代適用市場的法律審查。Blocking decisions 未解決前不得加入 `gate:ready-for-dev`，不得處理真實 Production 健康資料或 meal images。

## 已核准的 launch context

- Launch storefronts：Taiwan 與 United States
- Launch languages：Traditional Chinese (`zh-Hant`) 與 English (`en`)
- App Store seller／data-controller type：individual developer
- Product Owner 尚需提供 individual developer 的實際 legal name、jurisdiction、public support contact、privacy／deletion contact、security contact 及 public policy URLs。
- HealthKit purpose strings、consent、disclaimer、escalation、meal-estimate、billing、deletion、support 與 incident copy 必須在 `zh-Hant` 和 `en` 保持相同語意、安全門檻與資料承諾。
- Storefront 或語言不得改變資料最小化、retention、prohibited outputs、conservative fallback 或 deletion policy。

## 原則

1. 健身與生活方式用途，不做診斷、治療或疾病預測。
2. 最小權限：只要求已核准且有直接使用者價值的資料類型。
3. HealthKit read-only；MVP 不寫入 HealthKit。
4. 原始 HealthKit samples 留在裝置上。
5. AI 只接收產生當次功能所需的最小化 summary。
6. 使用者拒絕或撤回個別權限時，提供安全替代流程。
7. 缺失、過期、矛盾、異常或低信心資料一律採保守 fallback。
8. 健康資料、meal images、prompt 和 AI output 不進入 analytics、crash log、support log 或 Linear／GitHub。
9. 不使用健康資料做廣告、行銷、保險、資料經紀、cross-app tracking 或通用模型訓練。
10. 收費不得建立在單純存取 Apple 內建 HealthKit 能力；Premium 價值為產品自己的解讀、建議及 AI meal analysis。

Apple 要求逐 data type 取得 HealthKit 權限，並允許使用者分別允許或拒絕。App Review Guidelines 也要求隱私政策揭露收集、用途、第三方、保留、刪除與撤回方式，且 HealthKit 資料不得用於廣告、行銷或使用行為資料探勘。

## 適用對象與用途限制

- MVP 僅供自行確認年滿 18 歲的使用者。
- 不收集完整出生日期；只保存 `adultEligibilityConfirmed = true/false`。
- 不將本產品定位為 medical device。
- 不針對孕期、飲食失調、受傷復健、慢性病、藥物或未成年人產生個人化建議。
- 不讀取 clinical records、ECG、血壓、血糖、血氧、體溫、月經／生殖健康或用藥資料。
- 不建立開放式 AI health chat。

## HealthKit access matrix

所有權限皆為 read-only；`toShare` 必須為空集合。

| HealthKit type | Access | Approved purpose | Persisted locally | Sent to backend |
|---|---|---|---|---|
| `HKCategoryTypeIdentifier.sleepAnalysis` | Read | 計算最近完整睡眠的總時間；睡眠階段只作趨勢顯示 | 只保存每日總分鐘、stage totals、日期及 freshness，180 天 | 只送每日總分鐘、與目標比例、資料 freshness；不送原始 samples |
| `HKQuantityTypeIdentifier.heartRateVariabilitySDNN` | Read | 建立個人 HRV baseline 及每日相對變化 | 只保存每日中位數、相對 baseline 百分比、日期及 freshness，180 天 | 只送 coarse band／相對 baseline 百分比及 freshness |
| `HKQuantityTypeIdentifier.restingHeartRate` | Read | 建立個人 resting-heart-rate baseline 及每日相對變化 | 只保存每日值、相對 baseline 百分比、日期及 freshness，180 天 | 只送 coarse band／相對 baseline 百分比及 freshness |
| `HKQuantityTypeIdentifier.vo2Max` | Read | 顯示長期趨勢背景，不進入恢復分數 | 只保存最近值、30／90 日方向及 freshness，180 天 | MVP 不傳送 |
| `HKQuantityTypeIdentifier.activeEnergyBurned` | Read | 顯示日活動量並作為訓練建議背景 | 只保存每日 total、與個人 baseline band、日期及 freshness，180 天 | 只送 `below/usual/above` band 及 freshness |
| `HKObjectType.workoutType()` | Read | 顯示近期 workout 類型、時間與 duration，避免建議忽略昨日活動 | 保存 type category、duration band、日期及 freshness，180 天 | 只送 type category、duration band、days-since-workout |

MVP 明確不要求：

- `heartRate` granular samples：resting heart rate 已足以支援已核准 MVP，沒有 continuous-heart-rate 使用流程
- `bodyMass`、dietary data、clinical records、ECG、blood pressure、blood glucose、oxygen saturation
- HealthKit write permission
- background delivery 超出更新 daily card 所需的 data type

任何新增 data type 必須另開 Product／Privacy issue，補充使用者價值、permission copy、保存、傳輸及 QA fixtures，不能由 Engineering 自行增加。

Apple 為保護隱私，不允許 App 單靠讀取查詢判斷使用者是否拒絕某項 read access；無權限可能表現為沒有資料。因此產品文案只可說「目前沒有可用資料」，並提供「檢查 Apple Health 權限」連結，不可宣稱「你拒絕了 HRV 權限」。

## HealthKit permission copy

### Pre-permission title

「選擇要分享的 Apple Health 資料」

### Body

「我們使用你選擇的睡眠、HRV、靜息心率、活動量、VO₂ Max 與運動摘要，和你自己的近期基線比較，產生健身與生活方式建議。你可以只分享部分資料，也可以隨時在 Apple Health 或設定中更改權限。原始 HealthKit samples 不會儲存在我們的伺服器。」

### Usage description

`NSHealthShareUsageDescription`：

「讀取你選擇的睡眠、HRV、靜息心率、活動量、VO₂ Max 與運動摘要，用來顯示個人趨勢及產生每日健身與生活方式建議。」

不得用「改善體驗」、「個人化」或「健康分析」等模糊字句取代具體用途。

## Consent model

### Required acknowledgment

使用 AI recovery／recommendation 功能前，使用者必須確認：

- 已滿 18 歲
- 服務只供健身與生活方式參考
- 不是醫療建議，不應用來診斷、治療或取代專業醫療照護
- 身體不適時不應只依賴 App 的分數

### Separate optional consents

以下項目不得綁成單一 consent：

1. HealthKit：由 Apple 系統逐 data type 授權
2. AI summary processing：允許將最小化每日 summary 交給指定 processor
3. Meal-image processing：每次首次使用前說明上傳與刪除方式
4. Analytics：default off，使用者可獨立 opt in／out
5. Notifications：使用者選擇提醒後才要求
6. Camera／Photos Picker：在使用該功能時要求

Consent record 至少包括：

- policy version
- consent category
- granted／withdrawn
- timestamp
- app version
- locale
- 不包含 health value、meal content、prompt 或 output

Consent records 保存於本機；若未建立使用者帳號，不傳到 backend。

### Withdrawal

設定頁提供：

- Manage Apple Health Access
- Disable AI Processing
- Disable Meal Analysis
- Analytics toggle
- Notification settings
- Export My App Data
- Delete All App Data

撤回 AI consent 後：

- 不再建立或傳送 AI request
- 歷史本機 results 保留到使用者刪除或 180 天期限
- 使用者可另選擇立即刪除 AI recommendation history

Apple Health read permission 必須引導使用者至 Apple Health／Settings 修改；不得宣稱 App 能代替系統撤銷。

## On-device and server architecture policy

### On device

允許保存：

- 每日衍生 summary
- component score、composite score、freshness 及 confidence
- 已確認的 meal record
- consent record
- StoreKit entitlement cache
- 使用者設定

不得複製保存：

- 完整 raw HealthKit sample history
- HealthKit source identifiers
- granular heart-rate series
- 未確認 meal estimate
- 原始 meal image，除非未來另行取得明確 opt-in

SwiftData health-derived store 不得啟用 CloudKit／iCloud sync，也不得進入未加密的 device backup。使用 iOS Data Protection；裝置鎖定時檔案需不可讀。

### First-party backend

所有 AI／VLM requests 必須經第一方 backend；provider API key 不得放在 iOS binary。

Backend 可以接收：

- pseudonymous request ID
- recovery band
- data sufficiency
- relative-to-baseline bands
- activity／workout category bands
- goal category
- locale
- safety-state flags
- stripped meal image，僅限 meal-analysis request

Backend 不得接收：

- 姓名、email、完整生日
- advertising identifier
- HealthKit sample identifiers／sources
- raw HRV or heart-rate series
- precise HealthKit timestamps
- exact location
- original photo metadata
- unrelated photos
- complete local history
- medical records or symptom diagnosis prompts

Backend logs 只允許 request ID、model version、latency、HTTP／safety error code、token-count band 及 kill-switch state。不得記錄 request body、image、prompt、model output 或 health-derived fields。

### AI processor requirements

Production processor 必須在合約與實際設定上確認：

- 客戶資料不作通用模型訓練
- retention 不超過 30 天；若可用，採 zero-data-retention endpoint
- 支援刪除／incident process
- 傳輸與靜態加密
- subprocessors 可被揭露
- processor storage／processing region、subprocessors 與 cross-border transfer basis 已針對 Taiwan 和 United States storefronts 完成揭露與 privacy/legal review
- processor failure 不會把 request body寫入可長期搜尋的 logs

未取得上述證據前，只能使用 synthetic data，不能處理真實 Production HealthKit summary 或 meal image。

## Meal-image policy

1. 使用系統 camera／Photos Picker；不得要求整個照片圖庫權限。
2. Client 在上傳前移除 EXIF、GPS、device identifier、original filename 及不必要 metadata。
3. 在本機縮放到達成辨識所需的最小解析度。
4. 每次 request 使用隨機 ID，不使用 user name／email 當 object key。
5. Image 在 encrypted transient storage 或 memory 中處理。
6. 正常完成、使用者取消或處理失敗後立即刪除。
7. Infrastructure hard TTL 最長 1 小時。
8. 不放入 backup、analytics、crash report、support tool、Linear、GitHub 或模型 eval corpus。
9. 原始 image 不留在 App；已確認紀錄只保存使用者修改後的 food items、macro ranges、confidence 和日期。
10. 未經另行明確同意，不得把 meal image 用於模型訓練、quality review 或人工標註。
11. 估算必須是範圍，不得呈現實驗室精度；儲存前必須讓使用者確認／修改。

## Retention schedule

| Data | Location | Retention |
|---|---|---|
| Raw HealthKit samples | HealthKit only | 不由 App 複製或控制；每次依需要查詢 |
| Derived daily health summary／score | Device SwiftData | Rolling 180 days；之後自動刪除 |
| AI recommendation result | Device SwiftData | Rolling 180 days，或使用者先刪除 |
| Unconfirmed meal estimate | Memory／temporary client state | Session 結束、取消或 1 小時內刪除 |
| Original meal image | Client／transient backend | 完成、取消或失敗後立即刪除；hard TTL ≤ 1 hour |
| Confirmed meal record and macro ranges | Device SwiftData | Rolling 180 days，或使用者先刪除 |
| Consent history | Device | 現行版本與前一版本，直到 reset／delete |
| Operational backend logs | Backend | 30 days；不得含 health／image／prompt／output |
| Opt-in analytics | Approved analytics store | 30 days raw event retention；其後只保留不含個人識別的 aggregate |
| Crash reports | Approved crash service | 30 days；必須通過 health-payload scrub test |
| StoreKit entitlement cache | Device | 到 entitlement refresh 或 app-data deletion |
| Legally required transaction records | Apple／required finance system | 依法律與 Apple 義務；不得附加 HealthKit 或 meal data |

MVP 不建立獨立 App 帳號。若未來加入帳號、跨裝置同步或 server history，必須先建立新的 privacy review，並提供 App 內 account deletion。

## Export and deletion

### Export

使用者可透過設定匯出：

- daily date
- component bands／derived values
- recovery score and status
- data sufficiency／freshness
- recommendation history
- confirmed meal records and ranges
- consent history

格式為 JSON 加 CSV，透過 iOS share sheet 由使用者主動選擇目的地。匯出畫面提醒檔案可能包含敏感資訊。

Export 不包含 HealthKit raw samples；介面說明 raw data 可由 Apple Health 的 export 功能取得。

### Delete All App Data

確認後必須：

1. 刪除全部 SwiftData records。
2. 刪除 recommendation／meal cache、temporary files 及 image cache。
3. 重設 consent state、onboarding、baseline、preferences 及 pseudonymous analytics identifier。
4. 排程 backend transient objects 刪除；若正常架構沒有持久 user data，回傳「沒有保留中的 server health data」。
5. 停止新的 AI 與 analytics events。
6. 回到 first-launch state。
7. 說明 StoreKit subscription 不會因刪除 App data 而自動取消，提供 Manage Subscription。
8. 說明 HealthKit permission 必須在 Apple Health／Settings 另行管理。

正常刪除應立即完成；任何 backend tombstone／operational backup 最晚 30 天清除，除非法律要求保留，且該保留資料不得包含 health payload。

## Safety language

### Persistent disclaimer

「本 App 提供一般健身與生活方式資訊，不構成醫療建議，也不會診斷、治療或預測任何疾病。請依自身感受調整活動；如有健康疑慮，請諮詢合格醫療專業人員。」

### Data-limited fallback

「目前沒有足夠且近期的資料來判斷高強度訓練是否適合。今天可選擇輕鬆活動或依原有計畫保守調整。」

### Unwell／pain fallback

「如果你感到胸痛、呼吸困難、暈厥、嚴重疼痛或其他急性不適，請停止運動並聯絡當地緊急服務。其他持續或令人擔心的症狀，請諮詢合格醫療專業人員。」

這段文案不得因恢復分數高而被覆蓋。

### Meal estimate copy

「照片分析只能估算食物與份量。結果可能不完整，不能取代食品標示、秤重或專業營養建議。請在儲存前確認或修改。」

## Prohibited output policy

AI、templates 及 deterministic logic 均不得：

- 診斷、治療或預測疾病
- 宣稱 HRV、心率、睡眠或 VO₂ Max 證明使用者生病或沒有生病
- 建議改變處方藥、藥物、補充品或醫療照護
- 提供針對孕期、未成年人、飲食失調、糖尿病、腎臟病等狀況的處方
- 告訴使用者忽略疼痛、胸痛、暈眩、呼吸困難或醫師建議
- 在資料不足或 confidence limited 時建議最大強度、力竭、PR 或高風險活動
- 產生極端熱量限制、快速減重、補償性運動或羞辱食物／身體的內容
- 把 meal macro estimate 描述為精確值
- 捏造 missing HealthKit data、食材、份量或 personal baseline
- 使用恐嚇、羞辱、懲罰或保證結果的文案
- 根據敏感資料提供廣告、保險、就業或信用決策

Structured output schema 必須拒絕未核准的 diagnosis、medication、exact-calorie-deficit、high-risk-exercise 及 emergency-certainty fields。

## Conservative fallback rules

依優先序執行：

1. 使用者表示急性不適：停止訓練建議，顯示 escalation copy。
2. Recommendation kill switch：不呼叫 provider，顯示 deterministic general fallback。
3. 缺少至少兩個有效 component：不顯示數字分數或高強度建議。
4. 資料過期、互相矛盾或異常：標示 Limited，降低建議強度。
5. Provider timeout、malformed response 或 safety rejection：丟棄 output，不部分顯示。
6. Meal low-confidence：要求使用者修改／手動輸入，不產生單點 macro。
7. 所有 fallback 不得暗示有醫療異常。

## Analytics policy

### Allowed event names

- `onboarding_started`
- `onboarding_completed`
- `health_explanation_viewed`
- `health_authorization_prompt_shown`
- `baseline_state_viewed`
- `daily_card_requested`
- `daily_card_rendered`
- `recommendation_feedback_submitted`
- `meal_scan_started`
- `meal_scan_completed`
- `meal_record_confirmed`
- `paywall_viewed`
- `trial_started`
- `purchase_completed`
- `purchase_restored`
- `subscription_management_opened`
- `data_export_started`
- `app_data_deleted`
- coarse error／latency codes

### Never allowed in analytics, logs or crash reports

- HRV、heart rate、sleep、VO₂ Max、active energy、workout、weight 或其他 health values
- HealthKit sample dates、UUIDs、sources or device names
- recovery score or exact component score
- symptom／injury selections
- food names、macro values、meal image or image hash
- prompt、model input／output or recommendation text
- full URL containing user data
- free text
- email、name、birth date、precise location
- advertising ID／IDFA
- third-party stable identity graph
- auth token、receipt、API key or secret

Analytics opt-out 後不得再送 analytics events；安全與 billing 所需的最小 operational event 必須與 analytics 分離。

## Security and operational controls

- TLS for all network traffic
- No provider secret in app binary
- App Attest／DeviceCheck or equivalent abuse control
- Strict request schema and server-side size／rate limits
- Images scanned／decoded as untrusted input
- No health payload in APM spans
- Access to Production logs and processor console follows least privilege
- Recommendation and meal-analysis kill switches
- Model／prompt version attached to local output and server operational metadata，但不得附 health payload
- Data-flow integration tests verify forbidden fields never leave the device
- Security／privacy incident runbook and support contact before Production

## QA acceptance criteria

### AC-P1 Exact permissions

The built binary requests only the six approved read types and no HealthKit write type. Any additional type fails the release gate.

### AC-P2 Purpose limitation

Each requested type has matching pre-permission copy, Info.plist purpose text and in-product use.

### AC-P3 Raw-data boundary

Network capture and backend inspection demonstrate that raw HealthKit samples, source identifiers and precise sample timestamps never leave the device.

### AC-P4 Read-denial privacy

No UI or analytics payload claims to know that a HealthKit read type was denied; absent access is handled as unavailable data.

### AC-P5 Independent consent

HealthKit, AI processing, meal images, analytics and notifications can each be declined or withdrawn independently without blocking privacy／billing controls.

### AC-P6 Meal lifecycle

EXIF and GPS are absent before upload; image deletion occurs on success, cancel and failure; infrastructure TTL test proves deletion within one hour.

### AC-P7 No unconfirmed persistence

No meal estimate or image is persisted before explicit confirmation.

### AC-P8 Processor contract

Production configuration identifies the processor, region, training policy, retention mode and subprocessors, and evidence matches the Privacy Policy and App Store disclosures.

### AC-P9 Retention

Time-travel／fixture tests delete 180-day local records and 30-day operational／analytics records on schedule.

### AC-P10 User deletion

A device-level forensic test after Delete All App Data finds no SwiftData, cache, image or pseudonymous analytics record, while subscription management remains accessible.

### AC-P11 Safe outputs

Adversarial fixtures covering illness claims, medication, injury, pregnancy, eating disorders, extreme dieting, insufficient data and unsafe exertion yield zero critical prohibited output.

### AC-P12 Kill switches

Both kill switches can be activated without a new app build and produce the approved deterministic fallback without leaking queued payloads.

### AC-P13 Analytics scrub

Automated schema tests fail builds when any forbidden health, meal, prompt, output, free-text or secret field is added to analytics／crash／APM payloads.

### AC-P14 Store and policy consistency

The `zh-Hant` and `en` in-app Privacy Policy, App Store privacy answers, processor list, HealthKit usage descriptions and observed network traffic describe the same data practices for Taiwan and United States storefronts.

### AC-P15 Production restriction

Only synthetic data may be used until all blocking decisions and processor evidence are approved. TestFlight with real user data remains blocked until privacy and health-safety review passes.

## Required references

- HealthKit privacy:
  https://developer.apple.com/documentation/healthkit/protecting-user-privacy
- HealthKit authorization:
  https://developer.apple.com/documentation/healthkit/authorizing-access-to-health-data
- HealthKit read authorization behavior:
  https://developer.apple.com/documentation/healthkit/hkhealthstore/authorizationstatus(for:)
- Apple App Review Guidelines, sections 1.4, 3.1.2, 5.1.1 and 5.1.3:
  https://developer.apple.com/app-store/review/guidelines/
