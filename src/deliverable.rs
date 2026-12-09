use std::{fs, path::Path};

pub trait Deliverable {
    fn deliver(&self, destination: &Path) -> anyhow::Result<()>;
}

pub struct DeliverablePackage(pub Vec<Box<dyn Deliverable>>);

impl DeliverablePackage {
    pub fn deliver(
        &self,
        destination: impl AsRef<Path>,
        package_name: Option<impl AsRef<str>>,
    ) -> anyhow::Result<()> {
        let DeliverablePackage(deliverables) = self;
        let destination = if deliverables.len() > 1 {
            let folder = destination.as_ref().to_path_buf().join(
                package_name
                    .map(|s| s.as_ref().to_string())
                    .unwrap_or("Deliverables".to_string()),
            );
            if folder.exists() {
                fs::remove_dir_all(&folder)?;
            }
            fs::create_dir(&folder)?;
            folder
        } else {
            destination.as_ref().to_path_buf()
        };
        for deliverable in deliverables {
            deliverable.deliver(&destination)?;
        }
        Ok(())
    }
}
