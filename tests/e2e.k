import std;
import format_base64url from "..";
fn main() {
    var row = 0; var col = 0; var out = str("");
    assert(format_base64url::encode_url("\xfb\xff", false, 0, out, row, col) == 0 && out[..] == "-_8");
    assert(format_base64url::base64url_diagnostic(format_base64url::decode_url("-_9", false, false, out, row, col)) == "nonzero tail bits" && col == 3);
    assert(format_base64url::decode_url("AA\r\n+/", false, true, out, row, col) == 1 && row == 2 && col == 1 && out.len == 3);
    assert(format_base64url::encoded_len(2, true) == 4 && format_base64url::encoded_len(2, false) == 3);
    assert(format_base64url::decoded_max_len(4) == 3);
    assert(format_base64url::is_valid_base64url("-_8", false, false) && !format_base64url::is_valid_base64url("-_9", false, false));
    var np: u8[>..] = []; format_base64url::encode_nopad("\xfb\xff", np); assert(np[..] == "-_8");
    var npd: u8[>..] = []; assert(format_base64url::decode_nopad(np[..], npd) && npd[..] == "\xfb\xff");
    var raw = str(""); let s = "|\n,\r\n\x00"; assert(format_base64url::encode_url(s, true, 4, raw, row, col) == 0 && row == 2);
    assert(format_base64url::decode_url(raw, true, true, out, row, col) == 0 && out[3..] == s);
    var pad_out = str(""); assert(format_base64url::decode_url("YQ==", true, false, pad_out, row, col) == 0 && pad_out[..] == "a");
    var big64: u8[65] = [65; 65]; var b64e: u8[>..] = []; var b64d: u8[>..] = []; var bl = 0; var bc = 0;
    assert(format_base64url::encode_url(big64[..], true, 0, b64e, bl, bc) == 0);
    assert(format_base64url::decode_url(b64e[..], true, false, b64d, bl, bc) == 0 && b64d[..] == big64[..]);
    b64d.clear(); assert(format_base64url::decode_url(b64e[..], true, true, b64d, bl, bc) == 0 && b64d[..] == big64[..]);
    b64e[10] = 33; assert(format_base64url::decode_url(b64e[..], true, false, b64d, bl, bc) == 1);
    assert(format_base64url::decode_url("A=", true, false, b64d, bl, bc) == 2 && format_base64url::decode_url("AA=A", true, false, b64d, bl, bc) == 2 && format_base64url::decode_url("AB==", true, false, b64d, bl, bc) == 3);
    assert(format_base64url::decode_url("A\r\n=", true, true, b64d, bl, bc) == 2 && format_base64url::decode_url("AA=A", true, true, b64d, bl, bc) == 2 && format_base64url::decode_url("!", true, true, b64d, bl, bc) == 1 && format_base64url::decode_url("AB==", true, true, b64d, bl, bc) == 3);
    print("E2E OK");
}
