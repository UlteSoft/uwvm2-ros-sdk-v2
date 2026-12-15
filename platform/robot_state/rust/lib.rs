//! Read-only Robot State guest. No command or actuator imports.
#![no_std]

use uwrosv2::{capability, driver, Capability, MemoryRecord};
pub use uwrosv2::{Error, Result};
pub mod profiles;
pub mod observation;
pub use observation::{DigitObservation, JointState};

/// No expiry for a read-only observation. The peer can still cancel or exit.
pub const NO_DEADLINE_NS: u64 = i64::MAX as u64;
pub const MAX_BYTES: usize = 15380;
const AGAIN: Error = Error { status: 11, reported: 0 };
const INVALID: Error = Error { status: 22, reported: 0 };

#[link(wasm_import_module = "uwvm_ros_v2.platform_extension.robot_state.v1")]
extern "C" {
    #[link_name = "version"]
    fn version() -> u32;
    #[link_name = "profile"]
    fn profile() -> u32;
    #[link_name = "wire.encode"]
    fn encode(t: u64, m: u32, src: u64, n: u64, dst: u64, cap: u64, used: u64) -> u32;
    #[link_name = "wire.decode"]
    fn decode(t: u64, m: u32, src: u64, n: u64, dst: u64, cap: u64, used: u64) -> u32;
    #[link_name = "feedback.submit"]
    fn submit(id: u64, m: u32, src: u64, n: u64, dst: u64, cap: u64, used: u64) -> u32;
    #[link_name = "feedback.take"]
    fn take(id: u64, m: u32, src: u64, n: u64, dst: u64, cap: u64, used: u64) -> u32;
}

type Import = unsafe extern "C" fn(u64, u32, u64, u64, u64, u64, u64) -> u32;
struct Region {
    index: u32,
    base: u64,
    bytes: u64,
    read: unsafe fn(u32, u64, &mut [u8]) -> u32,
    write: unsafe fn(u32, u64, &[u8]) -> u32,
}

/// One exclusive scratch region per client. Rust slices always live in memory zero.
pub struct Workspace(Option<Region>);

fn check(status: u32) -> Result<()> {
    if status == 0 { Ok(()) } else { Err(Error { status, reported: 0 }) }
}

impl Workspace {
    pub const fn primary() -> Self { Self(None) }

    /// Reserve a module-local scratch region. 32768 bytes fit any supported record.
    ///
    /// # Safety
    /// Own the entire region exclusively until drop. Keep its tags, allocation,
    /// and module binding valid. Use a distinct region for every concurrent call.
    pub unsafe fn secondary(index: u32, base: u64, bytes: u64) -> Result<Self> {
        if index == 0 || bytes < 8 || base.checked_add(bytes - 1).is_none() {
            return Err(INVALID);
        }
        Ok(Self(Some(Region {
            index, base, bytes, read: uwrosv2::secondary::read, write: uwrosv2::secondary::write,
        })))
    }

    fn open(&mut self, alias: &str) -> Result<Capability> {
        if alias.is_empty() || alias.len() > 255 { return Err(INVALID); }
        let Some(s) = &self.0 else { return capability::open(alias) };
        if alias.len() as u64 > s.bytes - 8 { return Err(INVALID); }
        let mut id = [0; 8];
        unsafe {
            check((s.write)(s.index, s.base + 8, alias.as_bytes()))?;
            check(capability::open_at(s.index, s.base + 8, alias.len() as u64, s.base))?;
            check((s.read)(s.index, s.base, &mut id))?;
        }
        Capability::from_id(u64::from_le_bytes(id)).ok_or(INVALID)
    }

    fn call(&mut self, input: &[u8], output: &mut [u8], run: impl FnOnce(MemoryRecord) -> u32) -> Result<usize> {
        let size = input.len() as u64;
        let capacity = output.len() as u64;
        let mut length = [0; 8];
        let record = if let Some(s) = &self.0 {
            if size > s.bytes - 8 || capacity > s.bytes - 8 - size { return Err(INVALID); }
            let request = if size == 0 { s.base } else { s.base + 8 };
            if size != 0 { check(unsafe { (s.write)(s.index, request, input) })?; }
            MemoryRecord {
                memory: s.index, request, size, capacity, length_output: s.base,
                output: if capacity == 0 { s.base } else { s.base + 8 + size },
            }
        } else {
            MemoryRecord {
                memory: 0, request: input.as_ptr() as usize as u64, size, capacity,
                output: output.as_mut_ptr() as usize as u64, length_output: length.as_mut_ptr() as usize as u64,
            }
        };
        let status = run(record);
        if status != 0 && status != 90 { check(status)?; }
        if let Some(s) = &self.0 {
            check(unsafe { (s.read)(s.index, s.base, &mut length) })?;
        }
        let n = u64::from_le_bytes(length);
        if status != 0 { return Err(Error { status, reported: n }); }
        if n > capacity { return Err(INVALID); }
        if let Some(s) = &self.0 {
            if n != 0 { check(unsafe { (s.read)(s.index, record.output, output.get_mut(..n as usize).ok_or(INVALID)?) })?; }
        }
        Ok(n as usize)
    }

    fn invoke(&mut self, op: Import, id: u64, input: &[u8], output: &mut [u8]) -> Result<usize> {
        self.call(input, output, |r| unsafe {
            op(id, r.memory, r.request, r.size, r.output, r.capacity, r.length_output)
        })
    }

    pub fn encode(&mut self, kind: u32, input: &[u8], output: &mut [u8]) -> Result<usize> {
        if input.is_empty() || input.len() > MAX_BYTES { return Err(INVALID); }
        self.invoke(encode, kind as u64, input, output)
    }

    pub fn decode(&mut self, kind: u32, input: &[u8], output: &mut [u8]) -> Result<usize> {
        if input.is_empty() || input.len() > MAX_BYTES { return Err(INVALID); }
        self.invoke(decode, kind as u64, input, output)
    }
}

fn word(data: &[u8], at: usize) -> Result<u64> {
    let bytes = data.get(at..).and_then(|tail| tail.first_chunk::<8>()).ok_or(INVALID)?;
    Ok(u64::from_le_bytes(*bytes))
}

/// A read-only driver session with a fixed profile, alias and memory selection.
pub struct Session<'a> {
    workspace: Workspace,
    alias: &'a str,
    profile: u32,
    capability: Option<Capability>,
    connected: bool,
    pending: bool,
    deadline: u64,
    sequence: u64,
    token: u64,
    total: usize,
    offset: usize,
    response: [u8; 4112],
    frame: [u8; MAX_BYTES + 1],
}

impl<'a> Session<'a> {
    pub fn new(workspace: Workspace, profile: u32, alias: &'a str) -> Self {
        Self {
            workspace, alias, profile, capability: None, connected: false, pending: false,
            deadline: 0, sequence: 0, token: 0, total: 0, offset: 0,
            response: [0; 4112], frame: [0; MAX_BYTES + 1],
        }
    }

    pub fn connect(&mut self) -> Result<()> {
        if self.connected || self.profile == 0 || self.profile != unsafe { profile() }
            || unsafe { version() } != 0x10000 { return Err(INVALID); }
        if self.capability.is_none() {
            self.capability = Some(self.workspace.open(self.alias)?);
        }
        let cap = self.capability.as_ref().ok_or(INVALID)?;
        self.workspace.call(&[], &mut self.response, |r| unsafe { driver::connect_record_at(cap, r) })?;
        self.connected = true;
        Ok(())
    }

    pub fn poll_unbounded(&mut self) -> Result<&[u8]> {
        self.poll(NO_DEADLINE_NS)
    }

    /// Retry status 11 with the same absolute monotonic deadline. The returned
    /// body borrows the session until the next operation. Disconnect on other errors.
    pub fn poll(&mut self, deadline_ns: u64) -> Result<&[u8]> {
        if !self.connected || deadline_ns == 0 || deadline_ns > NO_DEADLINE_NS { return Err(INVALID); }
        let cap = self.capability.as_ref().ok_or(INVALID)?;
        if self.deadline == 0 {
            self.token = self.token.checked_add(1).ok_or(INVALID)?;
            self.deadline = deadline_ns;
            self.total = 0;
            self.offset = 0;
        }
        if deadline_ns != self.deadline { return Err(INVALID); }
        if !self.pending {
            let next = self.sequence.checked_add(1).ok_or(INVALID)?;
            let kind = if self.offset == 0 { 2u64 } else { 3u64 };
            let fields = [next, deadline_ns, 24, 0x01504741 | (kind << 32), self.token,
                          self.offset as u64 | ((self.total as u64) << 32)];
            let mut request = [0; 48];
            for (slot, value) in request.chunks_exact_mut(8).zip(fields) {
                slot.copy_from_slice(&value.to_le_bytes());
            }
            self.workspace.invoke(submit, cap.id(), &request, &mut self.response)?;
            self.sequence = next;
            self.pending = true;
        }
        let used = self.workspace.invoke(take, cap.id(), &self.sequence.to_le_bytes(), &mut self.response)?;
        self.pending = false;
        let data = self.response.get(..used).ok_or(INVALID)?;
        if used <= 40 || word(data, 0)? != 0 || word(data, 8)? != (used - 16) as u64
            || word(data, 16)? != 0x0501504741 || word(data, 24)? != self.token { return Err(INVALID); }
        let position = word(data, 32)?;
        let total = (position >> 32) as usize;
        let page = data.get(40..).ok_or(INVALID)?;
        if position as u32 as usize != self.offset || total > self.frame.len() || total <= self.offset
            || (self.total != 0 && self.total != total) || page.len() > total - self.offset { return Err(INVALID); }
        self.total = total;
        let dst = self.frame.get_mut(self.offset..self.offset + page.len()).ok_or(INVALID)?;
        dst.copy_from_slice(page);
        self.offset += page.len();
        if self.offset != total { return Err(AGAIN); }
        if total < 9 || self.frame[0] != 0 || word(&self.frame, 1)? >> 32 != self.profile as u64 {
            return Err(INVALID);
        }
        self.deadline = 0;
        self.frame.get(1..total).ok_or(INVALID)
    }

    pub fn disconnect(&mut self) -> Result<()> {
        let cap = self.capability.as_ref().ok_or(INVALID)?;
        self.workspace.call(&[], &mut self.response, |r| unsafe { driver::disconnect_record_at(cap, r) })?;
        self.capability = None;
        self.connected = false;
        self.pending = false;
        self.deadline = 0;
        self.sequence = 0;
        Ok(())
    }

    pub fn into_workspace(self) -> Result<Workspace> {
        if self.capability.is_some() { return Err(INVALID); }
        Ok(self.workspace)
    }
}
