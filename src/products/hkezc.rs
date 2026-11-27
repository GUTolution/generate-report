use std::path::PathBuf;

use derive_typst_intoval::{IntoDict, IntoValue};

use crate::{
    deliverable::DeliverablePackage,
    deliverables::typst_pdf::{TypstPdf, build_engine},
    product::Product,
};

pub struct Hkezc {
    pub input_json: PathBuf,
    pub template_display_name: String,
}

#[derive(Debug, Clone, PartialEq, IntoValue, IntoDict)]
struct HkezcTemplateArgs {}

impl Product for Hkezc {
    fn deliverables(&self) -> DeliverablePackage {
        DeliverablePackage(vec![Box::new(TypstPdf {
            input_json: self.input_json.clone(),
            engine: build_engine("HKEZC_CN", "HKEZC_CN"),
            args: HkezcTemplateArgs {}.into_dict(),
            template_display_name: self.template_display_name.clone(),
        })])
    }
}
