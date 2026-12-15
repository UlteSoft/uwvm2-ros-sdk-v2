//! Read-only session in a secondary memory owned by this module.
use wros_robot::{profiles, Result, Session, Workspace};

/// # Safety
/// Reserve 32768 exclusively owned bytes at offset 1024 in memory 1,
/// with matching tags, for the entire lifetime of the session.
pub unsafe fn optimus() -> Result<Session<'static>> {
    let storage = unsafe { Workspace::secondary(1, 1024, 32768)? };
    Ok(Session::new(storage, profiles::TESLA_OPTIMUS_SITE_FULL, "joint-state"))
}
