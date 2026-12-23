#import "../../lib.typ": *
#import "../generic-bacteria/generic-bacteria.typ": probiotic-card

#let probiotics(report) = {
  pagebreak(weak: true)
  page(margin: (top: 118.74pt, left: 72pt, right: 72.525pt, bottom: 72pt))[
    #set text(size: 10pt)
    #title-bar([2.4 益生菌解讀 - 共8個菌種], [Probiotics - 8 species in total])
    #v(13.64pt, weak: false)
    #probiotic-card(report, "Bifidobacterium breve")[
      #card-bilingual(
        "短雙歧桿菌是嬰兒腸道最早定植的菌種之一，在成人腸道中的比例會隨年齡增長及飲食習慣改變而下降。此菌能發酵多種碳水化合物，產生乳酸及醋酸，有助維持腸道酸性環境、支持腸道屏障功能及免疫調節。部分菌株亦被發現能合成葉酸，但此特性因菌株而異。",
        "Bifidobacterium breve is one of the earliest colonisers of the infant gut, and its proportion in the adult gut declines with age and with changes in diet. The organism ferments a range of carbohydrates to lactate and acetate, which helps maintain an acidic environment in the gut and supports barrier function and immune regulation. Some strains have also been shown to synthesise folate, although this property is strain-dependent.",
      )
    ]
    #probiotic-card(report, "Lacticaseibacillus rhamnosus")[
      #card-bilingual(
        "鼠李糖乳桿菌是人體常見的菌群，容易在消化道駐紮，還能幫助其他菌種 的生長，定時足量補充能幫助失衡的消化道恢復菌叢平衡。它能通過調節免疫系統、增強腸道粘膜屏障，減少過敏反應和濕疹症狀， 並有助減少受感染的機率、預防和治療腹瀉、結合並排除毒素、降低齲齒(俗稱蛀牙)的風險。",
        "Lacticaseibacillus rhamnosus is a common commensal microorganism in the human body that readily colonizes the digestive tract and supports the growth of other beneficial bacteria. Regular supplementation in adequate amounts helps restore microbial balance in a dysbiotic gut. By modulating the immune system and strengthening the intestinal mucosal barrier, it helps reduce allergic reactions and eczema symptoms. Furthermore, it assists in lowering the risk of infections, preventing and managing diarrhea, binding and eliminating toxins, and reducing the risk of dental caries (tooth decay).",
      )
    ]
  ]
  page(margin: (top: 124.39pt, left: 72pt, right: 72.525pt, bottom: 72pt))[
    #set text(size: 10pt)
    #probiotic-card(report, "Lacticaseibacillus paracasei")[
      #card-bilingual(
        spacious: true,
        "副乾酪乳桿菌常見於口腔及腸道，能發酵多種糖類產生乳酸。研究顯示此菌可支持腸道屏障、調節局部免疫反應；部分研究亦觀察到它與減輕過敏性鼻炎及皮膚乾燥等症狀相關。此菌亦常用於發酵乳製品。",
        "Lacticaseibacillus paracasei is commonly found in the mouth and the gut, and ferments a range of sugars to produce lactic acid. Studies suggest that it supports the intestinal barrier and modulates local immune responses; some studies have also observed an association with relief of symptoms such as allergic rhinitis and skin dryness. The organism is also commonly used in fermented dairy products.",
      )
    ]
    #probiotic-card(report, "Lactiplantibacillus plantarum")[
      #card-bilingual(
        "植物乳桿菌廣泛存在於植物、發酵食品及人體腸道，能產生有機酸及天然抑菌物質，有助抑制有害菌、增強皮膚屏障及改善濕疹相關的皮膚炎症。",
        "Lactiplantibacillus plantarum is widely distributed in plants, fermented foods and the human gut. It produces organic acids and natural antimicrobial substances such as bacteriocins, which help inhibit some harmful organisms. The organism also supports intestinal barrier function, and some studies have observed improvement in eczema-related skin inflammation.",
      )
    ]
    #probiotic-card(report, "Bifidobacterium animalis subsp. lactis")[
      #card-bilingual(
        "乳雙歧桿菌主要來自發酵乳製品，可在人類腸道中檢出並短暫存活，但並非腸道的主要常住菌。此菌能黏附於腸道黏膜表面、產生乳酸及醋酸，有助抑制部分有害菌、支持腸道屏障及免疫調節。在排便頻率及免疫指標方面有較多研究。",
        "Bifidobacterium animalis subsp. lactis is primarily derived from fermented dairy products. While it can be detected in the human gut and survive transiently, it is not a predominant resident species of the intestinal microbiota. It adheres to the intestinal mucosal surface and produces lactic and acetic acids, which help inhibit certain harmful bacteria, support the intestinal barrier, and modulate immune responses. It has been extensively studied for its effects on bowel movement frequency and immune markers.",
      )
    ]
  ]
  page(margin: (top: 124.39pt, left: 72pt, right: 72.525pt, bottom: 72pt))[
    #set text(size: 10pt)
    #probiotic-card(report, "Bifidobacterium longum")[
      #card-bilingual(
        "長雙歧桿菌是成人腸道中較常見的雙歧桿菌之一，能利用多種碳水化合物，產生乳酸及醋酸，有助維持腸道酸性環境。此菌與黏液層的完整性及免疫耐受相關；部分研究觀察到它有助減少過敏反應及改善皮膚保濕。",
        "Bifidobacterium longum is one of the more common bifidobacteria in the adult gut. It uses a range of carbohydrates and produces lactate and acetate, helping to maintain an acidic environment in the gut. The organism has been associated with the integrity of the mucus layer and with immune tolerance; some studies have observed a reduction in allergic responses and improved skin hydration.",
      )
    ]
    #probiotic-card(report, "Ligilactobacillus salivarius")[
      #card-bilingual(
        "存在於人體小腸與口腔唾液中。特定菌株有助於平衡腸道菌叢、減少病原體定殖，並能調節免疫細胞激素分泌，輔助舒緩過敏反應與皮膚發炎不適，維持消化道與整體健康。",
        "Ligilactobacillus salivarius is naturally present in the human small intestine and oral saliva. Specific strains help balance gut microbiota, reduce pathogen colonization, and modulate immune cytokine secretion to help alleviate allergic reactions and skin inflammation, supporting digestive and overall health.",
      )
    ]
    #probiotic-card(report, "Lactobacillus acidophilus")[
      #card-bilingual(
        "對人體安全無害，能產生乳糖酶將乳糖分解為單醣，協助乳糖不耐症患者消化乳製品、減少腸胃不適。此外，它具有抗氧化特性，並能促進角質層神經醯胺生成、改善皮膚屏障與保濕功能，有助於舒緩乾燥、敏感及濕疹引起的皮膚不適。",
        "Lactobacillus acidophilus is safe for human consumption, it produces lactase to break down lactose into simple sugars, helping individuals with lactose intolerance digest dairy products and reduce gastrointestinal discomfort. Additionally, it possesses antioxidant properties and promotes ceramide production in the stratum corneum to strengthen the skin barrier and retain moisture, helping soothe dry, sensitive, and eczema-prone skin.",
      )
    ]
    #v(1fr)
    #block(text(fill: rgb("134f5c"), size: 8pt)[
      以上內容為健康資訊，不構成診斷或治療建議。如有持續或嚴重的腸胃或皮膚症狀，請諮詢醫生。 #linebreak()
      #emph[The information above is for general health education and does not constitute a diagnosis or treatment advice. Please consult a doctor if gastrointestinal or skin symptoms persist or are severe.]
    ])
  ]
}
