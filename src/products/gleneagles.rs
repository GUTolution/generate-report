use std::path::PathBuf;
use typst::foundations::IntoValue;

use derive_typst_intoval::{IntoDict, IntoValue};

use crate::{
    deliverable::DeliverablePackage,
    deliverables::typst_pdf::{TypstPdf, build_engine},
    product::Product,
    utils::Lang,
};

#[derive(Debug, Clone, PartialEq)]
pub struct Gleneagles {
    pub lang: Lang,
    pub show_gleneagles_logo: bool,
    pub input_json: PathBuf,
    pub template_display_name: String,
}

#[derive(Debug, Clone, PartialEq, IntoValue, IntoDict)]
struct GleneaglesTemplateArgs {
    show_gleneagles_logo: bool,
}

impl Product for Gleneagles {
    fn deliverables(&self) -> DeliverablePackage {
        DeliverablePackage(vec![Box::new(TypstPdf {
            input_json: self.input_json.clone(),
            engine: match self.lang {
                Lang::EN_US => build_engine("Gleneagles_ENG", "Gleneagles_ENG"),
                Lang::ZH_CN => build_engine("Gleneagles_CN", "Gleneagles_CN"),
            },
            args: GleneaglesTemplateArgs {
                show_gleneagles_logo: self.show_gleneagles_logo,
            }
            .into_dict(),
            template_display_name: self.template_display_name.clone(),
        })])
    }
}
