# format_base64url API

Import as `format_base64url`.

```k
fn base64url_diagnostic(rc: i64) -> const u8[:]
fn alphabet() -> const u8[:]
fn encoded_len(src_len: i64, padded: bool) -> i64
fn decoded_max_len(b64_len: i64) -> i64
fn encode_url(src: const u8[:], padded: bool, wrap: i64, out: u8[>..]&, line: i64&, col: i64&) -> i64
fn decode_url(src: const u8[:], padded: bool, wrapped: bool, out: u8[>..]&, line: i64&, col: i64&) -> i64
fn encode_nopad(src: const u8[:], out: u8[>..]&)
fn decode_nopad(src: const u8[:], out: u8[>..]&) -> bool
fn is_valid_base64url(src: const u8[:], padded: bool, wrapped: bool) -> bool
```
