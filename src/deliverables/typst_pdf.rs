use std::{
    error::Error,
    fmt::Display,
    fs::OpenOptions,
    io::{BufReader, BufWriter, Read, Write},
    path::PathBuf,
    rc::Rc,
};

use derive_typst_intoval::IntoDict;
use include_dir::{Dir, include_dir};
use typst::{
    diag::SourceDiagnostic,
    ecow::EcoVec,
    foundations::{Bytes, Dict, IntoValue},
};
use typst_as_lib::{TypstEngine, TypstTemplateMainFile};

use crate::{
    deliverable::Deliverable,
    utils::{FileContents, sample_id_from_input_json_path},
};

static TEMPLATES: Dir = include_dir!("$CARGO_MANIFEST_DIR/templates/");

#[derive(Debug, Clone, IntoDict)]
struct TemplateInput {
    input_json: Bytes,
    production: bool,
    args: Dict,
}

pub struct TypstPdf {
    pub input_json: PathBuf,
    pub engine: Engine,
    pub args: Dict,
    pub template_display_name: String,
}

impl TypstPdf {
    fn compile(&self) -> anyhow::Result<FileContents> {
        println!("Reading input json from: {}", self.input_json.display());
        let mut reader = BufReader::new(OpenOptions::new().read(true).open(&self.input_json)?);
        let mut input_json = Vec::new();
        reader.read_to_end(&mut input_json)?;
        if self.template_display_name == "HKEZC_qP2_CN" {
            crate::products::hkezc_qp2::validate_input(&input_json)?;
        }
        let input_json = Bytes::new(input_json);
        let template_input = TemplateInput {
            input_json,
            args: self.args.clone(),
            production: true,
        };
        // println!("Compiling template: {template_display_name} ({selected_template})");
        match self
            .engine
            .compile_with_input(template_input.into_dict())
            .output
        {
            Ok(doc) => {
                println!(
                    "Successfully compiled input {}. ",
                    self.input_json.display()
                );
                Ok(typst_pdf::pdf(&doc, &Default::default())
                    .inspect_err(|err| eprintln!("Error while generating output PDF:\n{:?}", err))
                    .map_err(|err| TypstPdfGenerationError(err))?)
            }
            Err(err) => Err(err)?,
        }
    }
}

impl Deliverable for TypstPdf {
    fn deliver(&self, destination: &std::path::Path) -> anyhow::Result<()> {
        let sample_id = sample_id_from_input_json_path(&self.input_json);
        let output_pathbuf = PathBuf::from(destination);
        let output_filename = format!("{sample_id}_{}.pdf", self.template_display_name);
        let output_filepath = output_pathbuf.join(&output_filename);
        match self.compile() {
            Ok(compiled_pdf) => {
                println!("Writing output PDF to {output_filename}");
                let mut writer = BufWriter::new(
                    OpenOptions::new()
                        .read(true)
                        .write(true)
                        .create(true)
                        .open(output_filepath)?,
                );
                writer.write(&compiled_pdf)?;
                writer.flush()?;
                println!("Successful!");
                Ok(())
            }
            Err(err) => Err(err),
        }
    }
}

#[derive(Debug, Clone, Hash, PartialEq)]
struct TypstPdfGenerationError(EcoVec<SourceDiagnostic>);
impl Display for TypstPdfGenerationError {
    fn fmt(&self, f: &mut std::fmt::Formatter<'_>) -> std::fmt::Result {
        write!(f, "{:?}", self.0)
    }
}
impl Error for TypstPdfGenerationError {}

type Engine = Rc<TypstEngine<TypstTemplateMainFile>>;

#[derive(Debug, Clone, PartialEq, Eq)]
struct BuildEngineError {
    project_name: String,
    file_name: String,
}
impl Display for BuildEngineError {
    fn fmt(&self, f: &mut std::fmt::Formatter<'_>) -> std::fmt::Result {
        write!(
            f,
            "Failed to build Typst engine for project: {}, file: {}",
            self.project_name, self.file_name
        )
    }
}
impl Error for BuildEngineError {}

#[memoize::memoize]
fn build_engine_cached(
    project_name: String,
    file_name: String,
) -> Result<Engine, BuildEngineError> {
    let _build_engine_impl = || -> anyhow::Result<Engine> {
        let template_dir = TEMPLATES.get_dir(&project_name).unwrap();
        let fonts = template_dir
            .find(&format!("{project_name}/**/*.ttf"))?
            .chain(template_dir.find(&format!("{project_name}/**/*.ttc"))?);
        let source_files = template_dir.find(&format!("{project_name}/**/*.typ"))?;
        let other_files = template_dir
            .find(&format!("{project_name}/**/*.png"))?
            .chain(template_dir.find(&format!("{project_name}/**/*.jpg"))?)
            .chain(template_dir.find(&format!("{project_name}/**/*.json"))?)
            .chain(template_dir.find(&format!("{project_name}/**/*.svg"))?)
            .chain(template_dir.find(&format!("{project_name}/**/*.yml"))?)
            .chain(template_dir.find(&format!("{project_name}/**/*.yaml"))?);
        Ok(Rc::new(
            TypstEngine::builder()
                .main_file(
                    template_dir
                        .get_file(format!("{project_name}/{file_name}.typ"))
                        .unwrap()
                        .contents_utf8()
                        .unwrap(),
                )
                .with_static_source_file_resolver(source_files.map(|src| {
                    (
                        {
                            let mut p = src.path().components();
                            p.next();
                            p
                        }
                        .as_path()
                        .to_str()
                        .unwrap(),
                        src.as_file().unwrap().contents_utf8().unwrap(),
                    )
                }))
                .with_static_file_resolver(other_files.map(|src| {
                    (
                        {
                            let mut p = src.path().components();
                            p.next();
                            p
                        }
                        .as_path()
                        .to_str()
                        .unwrap(),
                        src.as_file().unwrap().contents(),
                    )
                }))
                .with_package_file_resolver()
                .fonts(fonts.map(|font| font.as_file().unwrap().contents()))
                .build(),
        ))
    };
    _build_engine_impl().map_err(|_| BuildEngineError {
        project_name: project_name.clone(),
        file_name: file_name.clone(),
    })
}

pub fn build_engine(project_name: impl AsRef<str>, file_name: impl AsRef<str>) -> Engine {
    build_engine_cached(
        project_name.as_ref().to_string(),
        file_name.as_ref().to_string(),
    )
    .unwrap()
}
