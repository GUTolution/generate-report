use std::path::PathBuf;

use typst::foundations::Dict;

use crate::{
    deliverable::DeliverablePackage,
    deliverables::typst_pdf::{TypstPdf, build_engine},
    product::Product,
};

pub struct HkezcQp2 {
    pub input_json: PathBuf,
    pub template_display_name: String,
}

impl Product for HkezcQp2 {
    fn deliverables(&self) -> DeliverablePackage {
        DeliverablePackage(vec![Box::new(TypstPdf {
            input_json: self.input_json.clone(),
            engine: build_engine("HKEZC_qP2_CN", "HKEZC_qP2_CN"),
            args: Dict::new(),
            template_display_name: self.template_display_name.clone(),
        })])
    }
}
