#import "../../lib.typ": *
#import "../generic-bacteria/generic-bacteria.typ": harmful-card

#let harmful-bacteria(report) = {
  pagebreak(weak: true)
  page(margin: (top: 109.84pt, left: 72pt, right: 72.525pt, bottom: 72pt))[
    #set text(size: 10pt)

    #title-bar(
      [2.3 潛在有害菌解讀 - 共4個菌種],
      [Potentially Harmful Microorganisms - 4 species in total],
    )
    #harmful-card(
      report,
      "Escherichia coli",
      significance: [#harmful-bilingual(
        spacious: true,
        "大腸桿菌是腸道常見菌群之一，大部分菌株無害。部分致病型與腸道發炎及腸道屏障受損相關。當此菌過度生長時，可能增加腸道發炎訊號、影響腸道屏障的完整性，間接與過敏體質及皮膚發炎傾向相關。",
        "Escherichia coli is a common member of the gut microbiota, and most strains are harmless. Certain pathotypes are associated with intestinal inflammation and impaired barrier function. Overgrowth may increase inflammatory signalling and compromise the integrity of the intestinal barrier, which is indirectly relevant to an allergic tendency and inflammatory skin conditions",
      )],
      sources: [#harmful-bilingual(
        spacious: true,
        "受污染的水源及食物、未徹底煮熟的肉類、生熟食物交叉污染、未經消毒或保存不當的飲品，以及處理食物前未洗手。",
        "Contaminated water and food, undercooked meat, cross-contamination between raw and cooked foods, unpasteurized or improperly stored drinks and poor hand hygiene before handling food.",
      )],
    )
    #harmful-card(
      report,
      "Staphylococcus aureus",
      significance: [#harmful-bilingual(
        spacious: true,
        "金黃葡萄球菌常見於皮膚、鼻腔及咽喉黏膜。研究顯示，異位性皮膚炎患者的皮膚定植率明顯高於健康人士，而且定植率隨病情嚴重程度上升。部分菌株會分泌毒素，可破壞皮膚屏障、加劇發炎及痕癢；腸道帶菌亦可能在腸道屏障受損時，增加系統性的免疫刺激。",
        "Staphylococcus aureus commonly colonises the skin, nose and throat. Colonisation rates are markedly higher in people with atopic dermatitis than in healthy individuals, and they rise with disease severity. Toxin-producing strains can disrupt the skin barrier and aggravate inflammation and itch. Gut carriage may also add to systemic immune stimulation when the intestinal barrier is compromised.",
      )],
      sources: [#harmful-bilingual(
        spacious: true,
        "皮膚傷口、鼻腔帶菌、共用毛巾及個人物品，以及受污染的食物與未冷藏熟食。",
        "Skin lesions, nasal carriage, shared towels and personal items, and contaminated food, especially cooked foods kept without refrigeration.",
      )],
    )
  ]
  page(margin: (top: 124.39pt, left: 72pt, right: 72.525pt, bottom: 72pt))[
    #set text(size: 10pt)

    #harmful-card(
      report,
      "Clostridioides difficile",
      significance: [#harmful-bilingual(
        "艱難梭菌可無症狀帶菌於腸道；當腸道微生態平衡被打破時，便會大量增殖，可能引起腹瀉、腹痛及腸道發炎。單憑檢出此菌並不等同現時正處於感染狀態或發病（可屬無症狀帶菌）。",
        "Clostridioides difficile can colonise the gut asymptomatically. When the gut microbial balance is disrupted, it can proliferate extensively, potentially causing diarrhoea, abdominal pain and intestinal inflammation. Detection of this organism alone does not mean the person is currently infected or symptomatic (it may represent asymptomatic carriage).",
      )],
      sources: [#harmful-bilingual(
        "艱難梭菌可產生毒素及芽孢（酒精搓手液難殺滅），常潛伏於醫院及護理設施的表面與器材。\n高危因素：  使用抗生素（尤以廣譜抗生素）、長期服用胃酸抑制劑（抑酸劑）、住院及年長人士。",
        "Clostridioides difficile can produce toxins and spores (which are resistant to alcohol-based hand rubs), commonly persisting on surfaces and equipment in hospitals and care facilities.\nRisk Factors: Antibiotic use (particularly broad-spectrum antibiotics), long-term use of acid suppressants (gastric acid inhibitors), hospitalisation, and older adults.",
      )],
    )
    #harmful-card(
      report,
      "Candida albicans",
      significance: [#harmful-bilingual(
        "白色念珠菌是腸道常見的伺機性酵母菌（真菌）。在菌群失衡、抗生素使用或高糖飲食的背景下，此菌可能過度增生。過度增生與腸道菌群失衡、腸道通透性增加及過敏體質相關；有研究亦觀察到腸道念珠菌定植與異位性皮膚炎之間的關聯。",
        "Candida albicans is a common opportunistic yeast (fungus) . Overgrowth may occur against a background of dysbiosis, antibiotic use or high sugar intake. Overgrowth has been linked to dysbiosis, increased intestinal permeability and an atopic tendency, and studies have observed an association between intestinal Candida colonisation and atopic dermatitis.",
      )],
      sources: [#harmful-bilingual(
        "白色念珠菌常見於口腔、腸道及皮膚，多數情況下與人體共存。\n高危因素：高糖及高精製澱粉飲食、重複使用抗生素、免疫力下降，以及長期潮濕溫暖的皮膚環境。",
        "Candida albicans, commonly found in the oral cavity, gut, and on the skin; coexists harmlessly with the human body in most cases.\nRisk Factors: High-sugar and high-refined starch, repeated antibiotic use, weakened immunity, and persistently warm, moist skin environments.",
      )],
    )
  ]
}
