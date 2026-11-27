pub trait Product {
    fn deliverables(&self) -> crate::deliverable::DeliverablePackage;
}
