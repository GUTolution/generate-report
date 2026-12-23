#import "../../lib.typ": *

#let disclaimer-item(zh, en) = {
  pad(left: 6mm, grid(
    columns: (4mm, 1fr),
    column-gutter: 2mm,
    [•], [#zh],
  ))
  v(1mm)
  pad(left: 18mm, grid(
    columns: (4mm, 1fr),
    column-gutter: 2mm,
    [◦], [#en],
  ))
  v(4mm)
}

#let disclaimer(report) = page(margin: (
  top: 125.49pt,
  left: 72pt,
  right: 72.525pt,
  bottom: 72pt,
))[
  #title-bar([免責聲明、風險及檢測限制], [Disclaimer, Risks, and Limitations])
  #set text(size: 8pt, fill: primary)
  #set text(top-edge: 0.8em, bottom-edge: 0.2em)
  #set par(leading: 4.18pt, spacing: 0pt)
  #block(above: 3mm, below: 4mm)[
    1. 免責聲明與重要說明｜Disclaimer & Important Notes
  ]
  #disclaimer-item(
    "非醫療診斷用途： 本檢測旨在提供腸道健康資訊以作參考及優化之用，無意用於診斷、治療、治癒或預防任何疾病或病症（包括感染、濕疹或過敏疾病），亦不能取代持證醫護人員的專業醫療建議。本計劃未經美國食品藥物管理局（FDA）評估，我們不對其針對任何特定病症的安全性或有效性作出聲稱。",
    "Non-Medical Purpose: This test is intended to provide informational insights to support and optimize gut health. They are not intended to diagnose, treat, cure, or prevent any disease or medical condition (including infections, eczema, or allergic diseases), and do not substitute for professional medical advice from a licensed healthcare provider. The program has not been evaluated by the Food and Drug Administration (FDA), and no claims are made regarding its safety or efficacy for any specific medical condition.",
  )
  #disclaimer-item(
    "臨床解讀原則： 報告數據僅反映採樣當日的腸道狀況。檢出目標微生物僅代表樣本中存在該菌的核酸（DNA），並不等同於現時正處於感染狀態或致病；其檢出量及技術上的準確偵測，均不能單獨作為診斷依據或治療決定，必須結合臨床症狀、個人病史及其他適當評估作綜合解讀。",
    "Clinical Interpretation: Report data reflect the gut status on the day of collection only. Detection indicates the presence of target nucleic acid (DNA) in the sample, not active infection or pathogenicity. Neither the detected quantity nor accurate analytical detection alone establishes usefulness for diagnosing or treating conditions (such as eczema) or making treatment decisions; results must be interpreted alongside clinical symptoms, medical history, and other appropriate assessments.",
  )
  #disclaimer-item(
    "醫療諮詢建議： 如您有任何既往病症或健康疑慮，在開始任何補充劑或健康計劃前，請先諮詢您的醫護人員。切勿在未諮詢醫護人員的情況下，僅根據本報告結果擅自更改現有的飲食、藥物或醫療方案。",
    "Medical Consultation: Please consult your healthcare provider before starting any supplement or health program if you have pre-existing medical conditions. Do not alter your current diet, medication, or medical treatment plan solely based on this report without consulting a qualified healthcare professional.",
  )
  #block(above: 3mm, below: 4mm)[2. 檢測風險｜Risks]
  #disclaimer-item(
    "實驗室操作與技術風險： IMU-Blot 合作化驗所設有標準化的樣本處理及質控程序，但操作性或技術性誤差仍有可能發生（包括但不限於樣本或 DNA 受污染、標記錯誤，或因不可控因素導致未能取得特定菌種的可解釋結果）。遇此情況，實驗室可能會進行覆檢，或要求您提供第二個樣本以完成檢測。",
    "Laboratory & Technical Risks: While the laboratory (IMU-Blot) maintains standardized procedures and quality controls, operational or technical errors may still occur (including, but not limited to, sample or DNA contamination, mislabeling, or failure to obtain interpretable results for specific targets due to circumstances beyond control). In such cases, the laboratory may retest the sample or request a second sample to complete the analysis.",
  )
  #disclaimer-item(
    "假陽性及假陰性結果： 如同所有實驗室檢測，本報告仍存在出現假陽性（目標微生物實際不存在，但報告顯示檢出）或假陰性（目標微生物實際存在，但報告顯示未檢出）的風險。如有需要，建議進行進一步臨床檢測以驗證結果。",
    "False Positives & False Negatives: As with all laboratory tests, there is a risk of false-positive results (reporting a target as present when it is absent) or false-negative results (reporting a target as absent when it is present). Further clinical testing may be warranted to verify any results.",
  )
  #block(above: 3mm, below: 4mm)[3. 檢測限制｜Limitations]
  #disclaimer-item(
    "科學研究與個體差異： 腸道微生態學仍處於持續發展與積極研究的階段，未來的科學發現可能會改變現有對菌群與健康關聯的理解。此外，報告所引用的科學研究，其受試者的年齡、健康狀況及所用菌株可能與您存在差異，因此研究結果及相關建議未必完全適用於每位受測者。",
    "Scientific & Individual Variability: Gut microbiome science is an actively evolving field, and future research may alter current interpretations of how gut microbes relate to diet and health. Furthermore, participants in the cited scientific studies may differ from you in age, health status, and specific strains used; thus, study outcomes and recommendations may not apply equally to every individual.",
  )
]
