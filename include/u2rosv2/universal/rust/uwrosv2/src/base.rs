/// All addresses belong to the same memory of the immediate caller.
#[derive(Clone, Copy, Debug)]
pub struct MemoryRecord {
    pub memory: u32,
    pub request: u64,
    pub size: u64,
    pub output: u64,
    pub capacity: u64,
    pub length_output: u64,
}

/// Exchange bytes with module-local memories declared by repeated
/// `wrrs --secondary-memory WIDTH ADM FLAGS SHIFT MIN MAX` options.
/// Indices start at one. The primary Rust heap remains memory zero.
/// Out-of-range indices and byte ranges return 22. An MTE mismatch traps.
pub mod secondary {
    extern "C" {
        fn __wros_secondary_copy(memory: u32, raw: u64, local: *mut u8, size: usize, write: u32) -> u32;
    }

    /// Copy from the selected memory into a Rust slice.
    ///
    /// # Safety
    /// Keep the source allocated and readable. Synchronize access to the
    /// entire record. Shared memories use relaxed atomics for each byte.
    pub unsafe fn read(memory: u32, address: u64, data: &mut [u8]) -> u32 {
        unsafe { __wros_secondary_copy(memory, address, data.as_mut_ptr(), data.len(), 0) }
    }

    /// Copy from a Rust slice into the selected memory.
    ///
    /// # Safety
    /// Keep the destination allocated and exclusively writable for this
    /// transfer. The caller owns record publication and tag lifetimes.
    pub unsafe fn write(memory: u32, address: u64, data: &[u8]) -> u32 {
        unsafe { __wros_secondary_copy(memory, address, data.as_ptr().cast_mut(), data.len(), 1) }
    }
}

/// An execution capability bound to the current module instance and its grant.
#[derive(Debug, PartialEq, Eq)]
pub struct Capability(u64);

impl Capability {
    /// Recover a previously issued identifier. The VM rechecks the actual caller on every use.
    pub const fn from_id(id: u64) -> Option<Self> {
        if id == 0 { None } else { Some(Self(id)) }
    }
    pub const fn id(&self) -> u64 { self.0 }
    pub(crate) fn clear(&mut self) { self.0 = 0; }
}

/// A provider-owned identity. Retire through its provider's close or release operation.
#[derive(Debug, PartialEq, Eq)]
pub struct Resource(u64);

impl Resource {
    pub const fn from_id(id: u64) -> Option<Self> {
        if id == 0 { None } else { Some(Self(id)) }
    }
    pub const fn id(&self) -> u64 { self.0 }
    pub(crate) fn clear(&mut self) { self.0 = 0; }
}

/// Carrier failure. A short output may report the required capacity. For permission
/// observation, unsupported may also deliver a supported=false page of this length.
#[derive(Clone, Copy, Debug, PartialEq, Eq)]
pub struct Error {
    pub status: u32,
    pub reported: u64,
}
pub type Result<T> = core::result::Result<T, Error>;

pub(crate) const fn invalid() -> Error { Error { status: 22, reported: 0 } }
pub(crate) fn finish(status: u32, bytes: [u8; 8], capacity: usize) -> Result<usize> {
    let reported = u64::from_le_bytes(bytes);
    if status != 0 { return Err(Error { status, reported }); }
    if reported > capacity as u64 { return Err(Error { status: 22, reported }); }
    Ok(reported as usize)
}
pub(crate) fn address<T>(ptr: *const T) -> u64 { ptr as usize as u64 }
