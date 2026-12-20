import std;
import format_base64url from "..";
fn main() {
    var row = 0; var col = 0; var out = str("");
    assert(format_base64url::encode_url("\xfb\xff", false, 0, out, row, col) == 0 && out[..] == "-_8");
    assert(format_base64url::base64url_diagnostic(format_base64url::decode_url("-_9", false, false, out, row, col)) == "nonzero tail bits" && col == 3);
    assert(format_base64url::decode_url("AA\r\n+/", false, true, out, row, col) == 1 && row == 2 && col == 1 && out.len == 3);
    var raw = str(""); let s = "|\n,\r\n\x00"; assert(format_base64url::encode_url(s, true, 4, raw, row, col) == 0 && row == 2);
    assert(format_base64url::decode_url(raw, true, true, out, row, col) == 0 && out[3..] == s);
    var pad_out = str(""); assert(format_base64url::decode_url("YQ==", true, false, pad_out, row, col) == 0 && pad_out[..] == "a");
    print("E2E OK");
}
