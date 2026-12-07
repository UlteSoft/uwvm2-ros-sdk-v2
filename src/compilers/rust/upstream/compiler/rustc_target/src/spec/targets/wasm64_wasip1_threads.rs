use crate::spec::Target;

pub(crate) fn target() -> Target {
    super::wasm64_wasip1::profile(false, true)
}
