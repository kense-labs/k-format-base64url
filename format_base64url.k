namespace format_base64url;
import std;
import .internal.radix;
fn base64url_diagnostic(rc: i64) -> const u8[:] { return radix::message(rc); }
fn alphabet() -> const u8[:] { return "ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz0123456789-_"; }
// wrap = 0 for a single line. Other widths must contain whole four-character groups.
fn encode_url(src: const u8[:], padded: bool, wrap: i64, out: u8[>..]&, line: i64&, col: i64&) -> i64 {
    line = 1; col = 1; if wrap < 0 || wrap % 4 != 0 { return 4; }
    var text = str(""); radix::encode(src, alphabet(), 6, 4, padded, text);
    for c in text {
        if wrap > 0 && col > wrap { out.append("\r\n"); line += 1; col = 1; }
        out.push(c); col += 1;
    }
    return 0;
}
fn decode_url(src: const u8[:], padded: bool, wrapped: bool, out: u8[>..]&, line: i64&, col: i64&) -> i64 {
    return radix::decode(src, alphabet(), 6, 4, padded, false, wrapped, out, line, col);
}
