namespace format_base64url;
import std;
import .internal.radix;

inline fn base64url_diagnostic(rc: i64) -> const u8[:] { return radix::message(rc); }

inline fn alphabet() -> const u8[:] {
    return "ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz0123456789-_";
}

inline fn encoded_len(src_len: i64, padded: bool) -> i64 {
    if src_len <= 0 { return 0; }
    if padded { return ((src_len + 2) / 3) * 4; }
    return (src_len * 4 + 2) / 3;
}

inline fn decoded_max_len(b64_len: i64) -> i64 {
    if b64_len <= 0 { return 0; }
    return (b64_len * 3) / 4;
}

// wrap = 0 for a single line. Other widths must contain whole four-character groups.
fn encode_url(src: const u8[:], padded: bool, wrap: i64, out: u8[>..]&, line: i64&, col: i64&) -> i64 {
    line = 1; col = 1;
    if wrap < 0 || wrap % 4 != 0 { return 4; }
    if wrap == 0 {
        let before = out.len;
        radix::encode(src, alphabet(), 6, 4, padded, out);
        col = 1 + (out.len - before);
        return 0;
    }
    var text = str("");
    radix::encode(src, alphabet(), 6, 4, padded, text);
    for c in text {
        if col > wrap { out.append("\r\n"); line += 1; col = 1; }
        out.push(c); col += 1;
    }
    return 0;
}

inline fn decode_url(src: const u8[:], padded: bool, wrapped: bool, out: u8[>..]&, line: i64&, col: i64&) -> i64 {
    return radix::decode(src, alphabet(), 6, 4, padded, false, wrapped, out, line, col);
}

inline fn encode_nopad(src: const u8[:], out: u8[>..]&) {
    radix::encode(src, alphabet(), 6, 4, false, out);
}

inline fn decode_nopad(src: const u8[:], out: u8[>..]&) -> bool {
    var line: i64 = 0;
    var col: i64 = 0;
    return radix::decode(src, alphabet(), 6, 4, false, false, false, out, line, col) == 0;
}

fn is_valid_base64url(src: const u8[:], padded: bool, wrapped: bool) -> bool {
    var tmp: u8[>..] = [];
    var line: i64 = 0;
    var col: i64 = 0;
    return radix::decode(src, alphabet(), 6, 4, padded, false, wrapped, tmp, line, col) == 0;
}
