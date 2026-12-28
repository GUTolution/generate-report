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

#[cfg(test)]
mod tests {
    use super::*;
    use typst::foundations::{Bytes, IntoValue};

    const REFERENCE_JSON: &[u8] =
        include_bytes!("../../templates/HKEZC_qP2_CN/reference/reference.json");

    fn production_inputs(json: &[u8]) -> Dict {
        let mut inputs = Dict::new();
        inputs.insert("production".into(), true.into_value());
        inputs.insert("input_json".into(), Bytes::new(json.to_vec()).into_value());
        inputs
    }

    fn render_page_count(inputs: Dict) -> anyhow::Result<usize> {
        let engine = build_engine("HKEZC_qP2_CN", "HKEZC_qP2_CN");
        let document = engine.compile_with_input(inputs).output?;
        let pdf = typst_pdf::pdf(&document, &Default::default()).unwrap();
        assert!(!pdf.is_empty());
        Ok(document.pages().len())
    }

    #[test]
    fn embedded_engine_renders_reference_input() {
        assert_eq!(
            render_page_count(production_inputs(REFERENCE_JSON)).unwrap(),
            15
        );
    }

    #[test]
    fn embedded_engine_rejects_missing_required_fields() {
        let reference = std::str::from_utf8(REFERENCE_JSON).unwrap();
        for field in [
            "report",
            "client",
            "sample",
            "id",
            "date",
            "name",
            "gender",
            "date_of_birth",
            "collected_date",
            "gut_microbiota_analysis_rating",
            "harmful_bacteria",
            "probiotics",
            "relative_abundance",
        ] {
            let missing = reference.replacen(
                &format!("\"{field}\":"),
                &format!("\"missing_{field}\":"),
                1,
            );
            assert_ne!(missing, reference, "Fixture must contain {field}");
            assert!(
                render_page_count(production_inputs(missing.as_bytes())).is_err(),
                "A missing required field must reject the report: {field}",
            );
        }
    }

    #[test]
    fn embedded_engine_renders_development_preview() {
        assert_eq!(render_page_count(Dict::new()).unwrap(), 15);
    }
}
