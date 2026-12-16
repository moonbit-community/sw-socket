///|
pub struct CString(Bytes)

///|
pub fn CString::as_bytes(self : CString) -> Bytes {
  let CString(inner) = self
  inner
}

///|
pub fn CString::from_bytes(bytes : Bytes) -> CString raise Failure {
  if bytes.length() == 0 {
    fail("CString cannot be empty")
  }
  CString(bytes)
}

///|
pub fn CString::from_string(string : String) -> CString {
  CString(@utf8.encode(string))
}

///|
pub fn CString::to_string(self : CString) -> String raise Failure {
  let CString(inner) = self
  @utf8.decode(inner) catch {
    _ => fail("Failed to decode CString as UTF-8")
  }
}

///|
pub fn CString::strlen(self : CString) -> UInt64 {
  let CString(inner) = self
  _ffi_strlen(inner)
}

///|
test "CString encodes UTF-8 without a byte order mark" {
  let value = CString::from_string("aé")
  assert_eq(value.as_bytes(), b"a\xc3\xa9")
  assert_eq(value.to_string(), "aé")
}
