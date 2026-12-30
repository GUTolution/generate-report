#import "../../lib.typ": *


#let introduction(report) = page[

  #v(18pt)
  #heading(level: 1)[科學原理及檢測技術]
  #heading(
    level: 2,
  )[科學化了解腸道菌群 \ A Scientific Understanding of Gut Microbiota]
  #[
    #block(above: 0pt, below: 0pt)[
      #set text(size: 11pt, fill: black, top-edge: 0.8em, bottom-edge: 0.2em)
      #set par(leading: 14.547pt - 11pt * 0.8, spacing: 18.094pt)
      腸道內棲息着多種微生物，在消化、免疫系統、大腦功能、新陳代謝和疾病預防方面發揮著至關重要的作用。當菌叢失衡，腸道屏障、免疫調節及代謝功能可能同時受到影響，並有機會引發或加重濕疹、過敏等與免疫相關的健康問題。因此，精準找出腸道微生物菌叢的失衡狀況，是處理這些問題的關鍵第一步。

      然而，腸道內的菌種數以千計，不同菌種對健康的意義並不相同。要具體回答「哪一種菌多了、哪一種菌少了」，需要一個能夠針對指定菌種、穩定給出定量結果的檢測方法 —— 實時定量聚合酶鏈反應（qPCR) 。
    ]
    #v(21.094pt)
    #block(above: 0pt, below: 0pt)[
      #set text(size: 11pt, fill: black, top-edge: 0.8em, bottom-edge: 0.2em)
      #set par(leading: 14.547pt - 11pt * 0.8, spacing: 18.094pt)
      The gut hosts a diverse community of microorganisms that plays an essential role in digestion, immunity, brain function, metabolism and disease prevention. When this community becomes imbalanced, barrier function, immune regulation and metabolism may all be affected, contributing to immune-related conditions such as eczema and allergy. Accurately identifying where the imbalance lies is therefore the critical first step.

      Thousands of species coexist in the gut, and each carries a different health implication. Answering the practical question of which organism is elevated and which is reduced requires a method that targets defined organisms and returns stable quantitative results ——  quantitative Polymerase Chain Reaction (qPCR).
    ]
    #v(18pt, weak: true)
  ]
  #pagebreak()


  #heading(
    level: 2,
  )[qPCR（實時定量聚合酶鏈反應）技術 \ qPCR (Quantitative polymerase chain reaction) technology]
  #[
    #block(above: 0pt, below: 0pt)[
      #set text(size: 11pt, fill: black, top-edge: 0.8em, bottom-edge: 0.2em)
      #set par(leading: 14.547pt - 11pt * 0.8, spacing: 18.094pt)
      本檢測採用實時定量聚合酶鏈反應 (qPCR)，針對與腸道微生態平衡及皮膚免疫相關的特定菌種進行定量分析。整個流程以分子生物學上成熟且標準化的方法進行，結果直接對應所檢測的菌種，毋須經由模型推算或資料後處理。
    ]
    #v(21.094pt)
    #block(above: 0pt, below: 0pt)[
      #set text(size: 11pt, fill: black, top-edge: 0.8em, bottom-edge: 0.2em)
      #set par(leading: 14.547pt - 11pt * 0.8, spacing: 18.094pt)
      This test uses Quantitative polymerase chain reaction (qPCR) to quantify a defined panel of bacterial and fungal targets relevant to gut microbial balance and skin immunity. The workflow is a mature, standardised molecular method, and each result corresponds directly to the organism tested, without modelling or post-hoc data inference.
    ]
    #v(18pt, weak: true)
  ]
  #v(3mm)
  #block[
    #set list(marker: [•], indent: 6mm, body-indent: 6mm, spacing: 8mm)
    #set par(spacing: 1.5mm)
    - #text(fill: primary)[高特異性：]每一菌種以特定引子偵測，訊號直接對應目標菌種，減少交叉反應造成的誤差。

      High specificity: each organism is detected by dedicated primers to minimize errors caused by cross-reactivity.

    - #text(fill: primary)[定量、可比較：]同一檢測平台下，不同時間點的結果可直接前後對比，適合療程及生活習慣介入的前後追蹤。

      Quantitative and comparable: results are directly comparable over time on the same platform, supporting before-and-after monitoring.

    - #text(fill: primary)[結果穩定、可重複：]不受分析模型或資料庫版本更新影響，避免同一份樣本在不同時間得出不一致的結論。

      Stable and reproducible: results are not affected by updates to analytical models or reference databases.
  ]
  #v(1fr)
  #set text(size: 7pt)
  #underline[檢測方法與限制 \ Test Method and Limitations]
  #v(1.5mm)
  #block(width: 100%)[
    #[
      #block(above: 0pt, below: 0pt)[
        #set text(size: 7pt, fill: black, top-edge: 0.8em, bottom-edge: 0.2em)
        #set par(leading: 9.26pt - 7pt * 0.8, spacing: 18.094pt)
        本檢測採用 qPCR 技術檢測指定微生物的辨識基因，並不檢測毒素或毒力基因，亦不能確認微生物是否存活或其功能是否活躍。結果應結合症狀、病史及其他適當檢查作綜合解讀，不能單獨用於診斷感染。
      ]
      #v(1pt)
      #block(above: 0pt, below: 0pt)[
        #set text(size: 7pt, fill: black, top-edge: 0.8em, bottom-edge: 0.2em)
        #set par(leading: 9.26pt - 7pt * 0.8, spacing: 18.094pt)
        This test uses qPCR to detect identification genes of selected microorganisms. It does not test for toxins or virulence genes, nor can it confirm microbial viability or functional activity. Results should be interpreted alongside symptoms, medical history, and other appropriate investigations, and cannot be used alone to diagnose infection.
      ]
      #v(0pt, weak: true)
    ]
  ]
  #pagebreak()



  #heading(
    level: 2,
  )[【腸-腦-皮軸】的關係及針對處理濕疹及其他皮膚症狀之應用 \ The role of the Gut–Brain–Skin Axis]
  // Original composite artwork extracted unchanged from the Canva SVG export.
  #v(5mm)
  #align(center, image("images/gut-brain-skin-canva.jpg", width: 104.4%))

  #pagebreak()


  #heading(level: 2)[通用益生菌的局限 \ The Limitations of Generic Probiotics]
  #[
    #block(above: 0pt, below: 0pt)[
      #set text(size: 11pt, fill: black, top-edge: 0.8em, bottom-edge: 0.2em)
      #set par(leading: 14.547pt - 11pt * 0.8, spacing: 18.094pt)
      益生菌常被視為腸道健康的通用方案。然而，同一配方應用於不同個體，效果存在相當差異。益生菌能否有效定植腸道和產生預期代謝物，均受菌株特性及宿主腸道環境影響；腸道微生態具高度個體差異，故單一配方難以適用於所有人。
    ]
    #v(21.094pt)
    #block(above: 0pt, below: 0pt)[
      #set text(size: 11pt, fill: black, top-edge: 0.8em, bottom-edge: 0.2em)
      #set par(leading: 14.547pt - 11pt * 0.8, spacing: 18.094pt)
      Probiotic products are frequently presented as a general solution for gut health. Yet the same formulation produces variable outcomes across individuals. Effective colonisation and metabolite production depend on strain characteristics and the host's gut environment, and the microbiome is highly individualised; no single formulation suits all users.
    ]
    #v(12pt, weak: true)
  ]
  #v(2mm)
  #heading(
    level: 2,
  )[檢測【潛在有害菌】的價值 \ The value of Potentially Harmful Microorganism]
  #[
    #block(above: 0pt, below: 0pt)[
      #set text(size: 11pt, fill: black, top-edge: 0.8em, bottom-edge: 0.2em)
      #set par(leading: 14.547pt - 11pt * 0.8, spacing: 18.094pt)
      僅評估益生菌水平，不足以全面反映腸道微生態狀況。益生菌數量處於參考範圍，而潛在有害菌同時過度生長者，菌群仍屬失衡，腸道屏障及免疫調節功能可能持續受影響。在此情況下，單靠更換或增加益生菌，改善幅度通常有限。
    ]
    #v(21.094pt)
    #block(above: 0pt, below: 0pt)[
      #set text(size: 11pt, fill: black, top-edge: 0.8em, bottom-edge: 0.2em)
      #set par(leading: 14.547pt - 11pt * 0.8, spacing: 18.094pt)
      Assessing probiotics alone does not adequately reflect gut ecology. Where probiotic levels fall within the reference range while Potentially Harmful Microorganisms are overgrown, the community remains imbalanced and barrier and immune regulation may stay compromised. In such cases, substituting or increasing probiotics usually achieves limited improvement.
    ]
    #v(12pt, weak: true)
  ]
  #v(2mm)
  #heading(
    level: 2,
  )[精準益生菌的重要性 \ The Importance of Precision Probiotics]
  #[
    #block(above: 0pt, below: 0pt)[
      #set text(size: 11pt, fill: black, top-edge: 0.8em, bottom-edge: 0.2em)
      #set par(leading: 14.547pt - 11pt * 0.8, spacing: 18.094pt)
      精準益生菌旨在按個別腸道狀況選擇菌株，被視為提升益生菌應用效益、並延伸至皮膚相關健康管理的發展方向。其原理是透過針對腸道微生態的介入，支持菌群平衡，從而為皮膚狀況的管理提供支援；而可靠的定量檢測技術，正是實踐此方向的前提——唯有先確認菌群失衡的具體所在，菌株選擇與介入次序方具客觀依據。
    ]
    #v(21.094pt)
    #block(above: 0pt, below: 0pt)[
      #set text(size: 11pt, fill: black, top-edge: 0.8em, bottom-edge: 0.2em)
      #set par(leading: 14.547pt - 11pt * 0.8, spacing: 18.094pt)
      Precision probiotics aim to match strains to an individual's gut profile and are regarded as a means of improving probiotic utility in skin-related health management. The approach supports microbial balance through targeted gut intervention, and reliable quantitative testing is the prerequisite: only once the specific site of imbalance is identified can strain selection and the sequence of intervention be objectively justified.
    ]
    #v(0pt, weak: true)
  ]
  #v(2mm)
  #block(
    width: 100%,
    height: 16.933mm,
    breakable: false,
    fill: conclusion-blue,
    stroke: black + 0.75pt,
    inset: 3mm,
    align(center, text(
      white,
      size: 10pt,
    )[
      結論：先確立失衡所在，再制定針對性改善方向 \
      Identify the imbalance before defining a targeted action plan
    ]),
  )
  #pagebreak()


  #heading(level: 2)[本檢測關注兩類微生物 \ Two Categories Covered by This Test]
  #set text(size: 12pt, fill: black.lighten(10%))
  #[
    #block(above: 0pt, below: 0pt)[
      #set text(size: 12pt, fill: black, top-edge: 0.8em, bottom-edge: 0.2em)
      #set par(leading: 15.87pt - 12pt * 0.8, spacing: 15.87pt)
      本專屬檢測組合專為關注濕疹及過敏的腸道健康需要而設計，以即時定量聚合酶鏈反應（qPCR）分析糞便樣本中的 12 個指定微生物目標，包括: 4 種潛在有害菌 及 8 種益生。

      透過了解這些菌種的數量及分佈，檢測可為評估與濕疹及過敏相關的腸道微生態提供參考，並協助專業人員因應個人情況，探討更有方向的飲食、生活習慣及營養管理。
    ]
    #v(13.47pt)
    #block(above: 0pt, below: 0pt)[
      #set text(size: 12pt, fill: black, top-edge: 0.8em, bottom-edge: 0.2em)
      #set par(leading: 15.87pt - 12pt * 0.8, spacing: 15.87pt)
      This exclusive test has been specifically designed to support gut health assessment in the context of eczema and allergies. Using quantitative polymerase chain reaction (qPCR), it analyses 12 selected microbial targets in a stool sample, including four potentially harmful bacteria and eight probiotic-associated bacteria. By providing information about the quantities and distribution of these microorganisms, the test offers insights into the gut microbiome in the context of eczema and allergies. It can also help practitioners explore more targeted dietary, lifestyle and nutritional approaches based on individual needs.
    ]
    #v(18pt, weak: true)
  ]
  #v(2mm)
  #set text(size: 11pt, fill: black)
  #block(breakable: false)[
    #table(
      columns: (1fr, 1fr),
      stroke: black + 0.75pt,
      inset: 2mm,
      [#text(
          primary,
          size: 10pt,
          weight: 600,
        )[潛在有害菌 \ Potentially Harmful Microorganisms] #v(
          2mm,
        ) #[
          #block(above: 0pt, below: 0pt)[
            #set text(
              size: 11pt,
              fill: black,
              top-edge: 0.8em,
              bottom-edge: 0.2em,
            )
            #set par(leading: 12.65pt - 11pt * 0.8, spacing: 18.094pt)
            腸道微生物菌叢中的致病細菌會破壞微生物平衡，導致感染、炎症及疾病。有害菌的主要來源包括受污染的食物和水、空氣中的病菌、接觸受感染的人或物體，以及環境中的污染物。它們能夠通過口腔、皮膚破損處或呼吸道等途徑進入人體，擾亂體內的微生物平衡，導致疾病。
          ]
          #v(20pt)
          #block(above: 0pt, below: 0pt)[
            #set text(
              size: 11pt,
              fill: black,
              top-edge: 0.8em,
              bottom-edge: 0.2em,
            )
            #set par(leading: 12.65pt - 11pt * 0.8, spacing: 18.094pt)
            Pathogenic microorganisms within the gut microbiota can disrupt microbial balance, leading to infection, inflammation, and disease. Major sources of these harmful microbes include contaminated food and water, airborne pathogens, contact with infected individuals or contaminated surfaces, and environmental pollutants. They can enter the body through routes such as the oral cavity, broken skin, or the respiratory tract, disturbing internal microbial homeostasis and causing illness.
          ]
          #v(0pt, weak: true)
        ]],
      [#text(
          primary,
          size: 10pt,
          weight: 600,
        )[益生菌 \ Probiotics] #v(2mm) #[
          #block(above: 0pt, below: 0pt)[
            #set text(
              size: 11pt,
              fill: black,
              top-edge: 0.8em,
              bottom-edge: 0.2em,
            )
            #set par(leading: 12.65pt - 11pt * 0.8, spacing: 18.094pt)
            益生菌是活的微生物，攝取足夠數量的益生菌可為宿主帶來健康益處。它們存在於發酵食品、膳食補充劑和特定乳製品中，透過與病原體抗爭、產生抗菌物質、調節免疫反應和強化腸道屏障等機制發揮作用。在飲食中包括富含益生菌的食物或補充劑，可以幫助消化系統健康，增強免疫系統，提高整體健康水平。
          ]
          #v(20pt)
          #block(above: 0pt, below: 0pt)[
            #set text(
              size: 11pt,
              fill: black,
              top-edge: 0.8em,
              bottom-edge: 0.2em,
            )
            #set par(leading: 12.65pt - 11pt * 0.8, spacing: 18.094pt)
            Probiotics are live microorganisms that, when administered in adequate amounts, confer a health benefit on the host. Commonly found in fermented foods, dietary supplements, and certain dairy products, they exert their effects by competing with pathogens, producing antimicrobial substances, modulating immune responses, and strengthening the intestinal barrier. Incorporating probiotic-rich foods or supplements into the diet supports digestive health, enhances immune function, and promotes overall well-being.
          ]
          #v(0pt, weak: true)
        ]],
    )
  ]
]
