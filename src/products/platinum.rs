use std::path::PathBuf;

use derive_typst_intoval::{IntoDict, IntoValue};

use crate::{
    deliverable::DeliverablePackage,
    deliverables::typst_pdf::{TypstPdf, build_engine},
    product::Product,
};

pub struct Platinum {
    pub input_json: PathBuf,
    pub template_display_name: String,
}

#[derive(Debug, Clone, PartialEq, IntoDict)]
struct PlatinumTemplateArgs {}

#[derive(Debug, Clone, PartialEq, IntoValue, IntoDict)]
struct PlatinumPercentileRankingTemplateArgs {}

impl Product for Platinum {
    fn deliverables(&self) -> DeliverablePackage {
        DeliverablePackage(vec![
            Box::new(TypstPdf {
                input_json: self.input_json.clone(),
                engine: build_engine("Platinum_ENG", "Platinum_ENG"),
                args: PlatinumTemplateArgs {}.into_dict(),
                template_display_name: self.template_display_name.clone(),
            }),
            Box::new(TypstPdf {
                input_json: self.input_json.clone(),
                engine: build_engine("Platinum_ENG", "Platinum_ENG_Percentile_Rankings"),
                args: PlatinumPercentileRankingTemplateArgs {}.into_dict(),
                template_display_name: self.template_display_name.clone() + "_Percentile_Rankings",
            }),
        ])
    }
}
