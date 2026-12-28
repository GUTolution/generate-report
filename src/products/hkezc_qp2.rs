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
    use typst::{
        foundations::{Bytes, IntoValue},
        layout::PagedDocument,
    };

    const REFERENCE_JSON: &[u8] =
        include_bytes!("../../templates/HKEZC_qP2_CN/reference/reference.json");

    fn production_inputs(json: &[u8]) -> Dict {
        let mut inputs = Dict::new();
        inputs.insert("production".into(), true.into_value());
        inputs.insert("input_json".into(), Bytes::new(json.to_vec()).into_value());
        inputs
    }

    #[test]
    fn embedded_engine_renders_reference_input() {
        let engine = build_engine("HKEZC_qP2_CN", "HKEZC_qP2_CN");
        let document = engine
            .compile_with_input::<_, PagedDocument>(production_inputs(REFERENCE_JSON))
            .output
            .unwrap();
        assert!(
            !typst_pdf::pdf(&document, &Default::default())
                .unwrap()
                .is_empty()
        );
        assert_eq!(document.pages().len(), 15);
    }

    #[test]
    fn embedded_engine_rejects_missing_required_fields() {
        let reference = std::str::from_utf8(REFERENCE_JSON).unwrap();
        let engine = build_engine("HKEZC_qP2_CN", "HKEZC_qP2_CN");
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
                engine
                    .compile_with_input::<_, PagedDocument>(production_inputs(missing.as_bytes()))
                    .output
                    .is_err(),
                "A missing required field must reject the report: {field}",
            );
        }
    }

    #[test]
    fn embedded_engine_renders_development_preview() {
        let engine = build_engine("HKEZC_qP2_CN", "HKEZC_qP2_CN");
        let document = engine
            .compile_with_input::<_, PagedDocument>(Dict::new())
            .output
            .unwrap();
        assert_eq!(document.pages().len(), 15);
    }
}
