///|
#external
type FFI_hostent

///|
#external
type FFI_sockaddr_in

///|
#borrow(hostname)
pub extern "c" fn _ffi_gethostbyname(hostname : @ctypes.CString) -> FFI_hostent = "gethostbyname"

///|
pub extern "c" fn _ffi_socket(
  domain : Int32,
  type_ : Int32,
  protocol : Int32,
) -> Int32 = "socket"

///|
#borrow(addr)
extern "c" fn _ffi_connect_internal(
  socket_fd : Int32,
  addr : FFI_sockaddr_in,
  addr_len : Int32,
) -> Int32 = "connect"

///|
pub fn _ffi_connect(socket_fd : Int32, addr : FFI_sockaddr_in) -> Int32 {
  let addr_len = _ffi_get_sockaddr_in_size()
  _ffi_connect_internal(socket_fd, addr, addr_len)
}

///|
#borrow(addr)
extern "c" fn _ffi_bind_internal(
  socket_fd : Int32,
  addr : FFI_sockaddr_in,
  addr_len : Int32,
) -> Int32 = "bind"

///|
pub fn _ffi_bind(socket_fd : Int32, addr : FFI_sockaddr_in) -> Int32 {
  let addr_len = _ffi_get_sockaddr_in_size()
  _ffi_bind_internal(socket_fd, addr, addr_len)
}

///|
pub extern "c" fn _ffi_listen(socket_fd : Int32, backlog : Int32) -> Int32 = "listen"

///|
type SIZE_T = UInt64

///|
type SSIZE_T = Int64

///|
#borrow(buf)
extern "c" fn _ffi_send_byte_array_internal(
  fd : Int32,
  buf : FixedArray[Byte],
  n : SIZE_T,
  flags : Int32,
) -> SSIZE_T = "send"

///|
#borrow(buf)
extern "c" fn _ffi_send_bytes_internal(
  fd : Int32,
  buf : Bytes,
  n : SIZE_T,
  flags : Int32,
) -> SSIZE_T = "send"

///|
pub fn _ffi_send_byte_array(
  fd : Int32,
  buf : FixedArray[Byte],
  flags : Int32,
) -> SSIZE_T {
  _ffi_send_byte_array_internal(fd, buf, buf.length().to_uint64(), flags)
}

///|
pub fn _ffi_send_bytes(fd : Int32, buf : Bytes, flags : Int32) -> SSIZE_T {
  _ffi_send_bytes_internal(fd, buf, buf.length().to_uint64(), flags)
}

///|
#borrow(buf)
extern "c" fn _ffi_recv_internal(
  fd : Int32,
  buf : FixedArray[Byte],
  n : SIZE_T,
  flags : Int32,
) -> SSIZE_T = "recv"

///|
pub fn _ffi_recv(fd : Int32, buf : FixedArray[Byte], flags : Int32) -> SSIZE_T {
  _ffi_recv_internal(fd, buf, buf.length().to_uint64(), flags)
}

///|
#borrow(buf, addr)
extern "c" fn _ffi_sendto_bytes_internal(
  fd : Int32,
  buf : Bytes,
  n : SIZE_T,
  flags : Int32,
  addr : FFI_sockaddr_in,
  addr_len : Int32,
) -> SSIZE_T = "sendto"

///|
#borrow(buf, addr)
extern "c" fn _ffi_sendto_byte_array_internal(
  fd : Int32,
  buf : FixedArray[Byte],
  n : SIZE_T,
  flags : Int32,
  addr : FFI_sockaddr_in,
  addr_len : Int32,
) -> SSIZE_T = "sendto"

///|
pub fn _ffi_sendto_bytes(
  fd : Int32,
  buf : Bytes,
  flags : Int32,
  addr : FFI_sockaddr_in,
) -> SSIZE_T {
  let addr_len = _ffi_get_sockaddr_in_size()
  _ffi_sendto_bytes_internal(
    fd,
    buf,
    buf.length().to_uint64(),
    flags,
    addr,
    addr_len,
  )
}

///|
pub fn _ffi_sendto_byte_array(
  fd : Int32,
  buf : FixedArray[Byte],
  flags : Int32,
  addr : FFI_sockaddr_in,
) -> SSIZE_T {
  let addr_len = _ffi_get_sockaddr_in_size()
  _ffi_sendto_byte_array_internal(
    fd,
    buf,
    buf.length().to_uint64(),
    flags,
    addr,
    addr_len,
  )
}

///|
#borrow(buf, addr)
extern "c" fn _ffi_recvfrom_internal(
  fd : Int32,
  buf : FixedArray[Byte],
  n : SIZE_T,
  flags : Int32,
  addr : FFI_sockaddr_in,
  addr_len : Int32,
) -> SSIZE_T = "_ffi_recvfrom_internal_wrapper"

///|
pub fn _ffi_recvfrom(
  fd : Int32,
  buf : FixedArray[Byte],
  flags : Int32,
  addr : FFI_sockaddr_in,
) -> SSIZE_T {
  let addr_len = _ffi_get_sockaddr_in_size()
  _ffi_recvfrom_internal(
    fd,
    buf,
    buf.length().to_uint64(),
    flags,
    addr,
    addr_len,
  )
}

///|
pub extern "c" fn _ffi_close(fd : Int32) -> Int32 = "close"
