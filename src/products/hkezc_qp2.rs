use std::{path::PathBuf, sync::OnceLock};

use anyhow::Context;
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

/// Validate the bytes that will be passed to Typst, before compiling or writing a PDF.
pub fn validate_input(bytes: &[u8]) -> anyhow::Result<()> {
    static VALIDATOR: OnceLock<Result<jsonschema::Validator, String>> = OnceLock::new();
    let validator = VALIDATOR.get_or_init(|| {
        let schema: serde_json::Value = serde_json::from_str(include_str!(
            "../../templates/HKEZC_qP2_CN/reference/schema.json"
        ))
        .map_err(|error| error.to_string())?;
        jsonschema::options()
            .with_draft(jsonschema::Draft::Draft202012)
            .should_validate_formats(true)
            .build(&schema)
            .map_err(|error| error.to_string())
    });
    let validator = validator
        .as_ref()
        .map_err(|error| anyhow::anyhow!("Cannot load qP2 input schema: {error}"))?;
    let input: serde_json::Value =
        serde_json::from_slice(bytes).context("The input file is not valid JSON")?;
    let errors: Vec<_> = validator
        .iter_errors(&input)
        .take(8)
        .map(|error| format!("{}: {error}", error.instance_path))
        .collect();
    anyhow::ensure!(
        errors.is_empty(),
        "qP2 input does not match specification:\n{}",
        errors.join("\n")
    );
    Ok(())
}

#[cfg(test)]
mod tests {
    use super::*;

    const SAMPLE: &str = include_str!("../../templates/HKEZC_qP2_CN/reference/qp2-test.json");

    #[test]
    fn accepts_complete_blank_and_reordered_inputs() {
        validate_input(SAMPLE.as_bytes()).unwrap();
        validate_input(include_bytes!(
            "../../templates/HKEZC_qP2_CN/reference/qp2-reference.json"
        ))
        .unwrap();
        let mut input: serde_json::Value = serde_json::from_str(SAMPLE).unwrap();
        input["probiotics"].as_array_mut().unwrap().reverse();
        validate_input(&serde_json::to_vec(&input).unwrap()).unwrap();
    }

    #[test]
    fn rejects_invalid_results_and_metadata() {
        for (path, value) in [
            ("/probiotics/0/relative_abundance", serde_json::json!(6)),
            ("/probiotics/0/id", serde_json::json!("P2")),
            (
                "/probiotics/0/name/en_HK",
                serde_json::json!("Wrong species"),
            ),
            (
                "/probiotics/1/name/en_HK",
                serde_json::json!("Bifidobacterium breve"),
            ),
            ("/report/date", serde_json::json!("2026-02-30")),
            ("/schema_version", serde_json::json!("invalid")),
        ] {
            let mut input: serde_json::Value = serde_json::from_str(SAMPLE).unwrap();
            *input.pointer_mut(path).unwrap() = value;
            assert!(
                validate_input(&serde_json::to_vec(&input).unwrap()).is_err(),
                "accepted {path}"
            );
        }
        assert!(validate_input(b"not JSON").is_err());
    }

    #[test]
    fn embedded_engine_accepts_application_inputs() {
        use typst::foundations::{Bytes, IntoValue};

        let mut inputs = Dict::new();
        inputs.insert("production".into(), true.into_value());
        inputs.insert(
            "input_json".into(),
            Bytes::new(SAMPLE.as_bytes().to_vec()).into_value(),
        );
        let engine = build_engine("HKEZC_qP2_CN", "HKEZC_qP2_CN");
        let document = engine.compile_with_input(inputs).output.unwrap();
        let pdf = typst_pdf::pdf(&document, &Default::default()).unwrap();
        assert!(!pdf.is_empty());
        assert_eq!(document.pages().len(), 15);
    }
}
