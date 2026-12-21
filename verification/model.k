import std;
import format_base64url from "..";
fn law(index: i64, expected: bool, actual: bool, post: bool) {
    print(index, " ", if expected { 1 } else { 0 }, " ", if actual { 1 } else { 0 }, " ", if post { 1 } else { 0 });
}
fn main() {
    let expected = ["", "", "", "", "_w==", "_w==", "_w==", "_w==", "__4=", "__4=", "__4=", "__4=", "__79", "__79", "__79", "__79", "__79_A==", "__79\r\n_A==", "__79_A==", "__79_A==", "__79_Ps=", "__79\r\n_Ps=", "__79_Ps=", "__79_Ps=", "__79_Pv6", "__79\r\n_Pv6", "__79_Pv6", "__79_Pv6", "__79_Pv6-Q==", "__79\r\n_Pv6\r\n-Q==", "__79_Pv6\r\n-Q==", "__79_Pv6-Q==", "__79_Pv6-fg=", "__79\r\n_Pv6\r\n-fg=", "__79_Pv6\r\n-fg=", "__79_Pv6-fg=", "__79_Pv6-fj3", "__79\r\n_Pv6\r\n-fj3", "__79_Pv6\r\n-fj3", "__79_Pv6-fj3", "__79_Pv6-fj39g==", "__79\r\n_Pv6\r\n-fj3\r\n9g==", "__79_Pv6\r\n-fj39g==", "__79_Pv6-fj3\r\n9g==", "__79_Pv6-fj39vU=", "__79\r\n_Pv6\r\n-fj3\r\n9vU=", "__79_Pv6\r\n-fj39vU=", "__79_Pv6-fj3\r\n9vU=", "__79_Pv6-fj39vX0", "__79\r\n_Pv6\r\n-fj3\r\n9vX0", "__79_Pv6\r\n-fj39vX0", "__79_Pv6-fj3\r\n9vX0", "__79_Pv6-fj39vX08w==", "__79\r\n_Pv6\r\n-fj3\r\n9vX0\r\n8w==", "__79_Pv6\r\n-fj39vX0\r\n8w==", "__79_Pv6-fj3\r\n9vX08w==", "__79_Pv6-fj39vX08_I=", "__79\r\n_Pv6\r\n-fj3\r\n9vX0\r\n8_I=", "__79_Pv6\r\n-fj39vX0\r\n8_I=", "__79_Pv6-fj3\r\n9vX08_I=", "__79_Pv6-fj39vX08_Lx", "__79\r\n_Pv6\r\n-fj3\r\n9vX0\r\n8_Lx", "__79_Pv6\r\n-fj39vX0\r\n8_Lx", "__79_Pv6-fj3\r\n9vX08_Lx", "__79_Pv6-fj39vX08_Lx8A==", "__79\r\n_Pv6\r\n-fj3\r\n9vX0\r\n8_Lx\r\n8A==", "__79_Pv6\r\n-fj39vX0\r\n8_Lx8A==", "__79_Pv6-fj3\r\n9vX08_Lx8A==", "", "", "", "", "_w", "_w", "_w", "_w", "__4", "__4", "__4", "__4", "__79", "__79", "__79", "__79", "__79_A", "__79\r\n_A", "__79_A", "__79_A", "__79_Ps", "__79\r\n_Ps", "__79_Ps", "__79_Ps", "__79_Pv6", "__79\r\n_Pv6", "__79_Pv6", "__79_Pv6", "__79_Pv6-Q", "__79\r\n_Pv6\r\n-Q", "__79_Pv6\r\n-Q", "__79_Pv6-Q", "__79_Pv6-fg", "__79\r\n_Pv6\r\n-fg", "__79_Pv6\r\n-fg", "__79_Pv6-fg", "__79_Pv6-fj3", "__79\r\n_Pv6\r\n-fj3", "__79_Pv6\r\n-fj3", "__79_Pv6-fj3", "__79_Pv6-fj39g", "__79\r\n_Pv6\r\n-fj3\r\n9g", "__79_Pv6\r\n-fj39g", "__79_Pv6-fj3\r\n9g", "__79_Pv6-fj39vU", "__79\r\n_Pv6\r\n-fj3\r\n9vU", "__79_Pv6\r\n-fj39vU", "__79_Pv6-fj3\r\n9vU", "__79_Pv6-fj39vX0", "__79\r\n_Pv6\r\n-fj3\r\n9vX0", "__79_Pv6\r\n-fj39vX0", "__79_Pv6-fj3\r\n9vX0", "__79_Pv6-fj39vX08w", "__79\r\n_Pv6\r\n-fj3\r\n9vX0\r\n8w", "__79_Pv6\r\n-fj39vX0\r\n8w", "__79_Pv6-fj3\r\n9vX08w", "__79_Pv6-fj39vX08_I", "__79\r\n_Pv6\r\n-fj3\r\n9vX0\r\n8_I", "__79_Pv6\r\n-fj39vX0\r\n8_I", "__79_Pv6-fj3\r\n9vX08_I", "__79_Pv6-fj39vX08_Lx", "__79\r\n_Pv6\r\n-fj3\r\n9vX0\r\n8_Lx", "__79_Pv6\r\n-fj39vX0\r\n8_Lx", "__79_Pv6-fj3\r\n9vX08_Lx", "__79_Pv6-fj39vX08_Lx8A", "__79\r\n_Pv6\r\n-fj3\r\n9vX0\r\n8_Lx\r\n8A", "__79_Pv6\r\n-fj39vX0\r\n8_Lx8A", "__79_Pv6-fj3\r\n9vX08_Lx8A"]; var data = str(""); for j in 16 { data.push((255 - j) as u8); }
    var k = 0; var n = 0;
    for padded in [true, false] { for size in 17 { for wrap in [0, 4, 8, 12, 3, -4] {
        var row = 0; var col = 0; var out = str("!"); let rc = format_base64url::encode_url(data[0..size], padded, wrap, out, row, col);
        let valid = wrap >= 0 && wrap % 4 == 0;
        var ok = out[..] == "!" && row == 1 && col == 1 && rc == 4;
        if valid {
            var back = str(""); let text = expected[n]; n += 1;
            ok = out[1..] == text && format_base64url::decode_url(text, padded, true, back, row, col) == 0 && back[..] == data[0..size];
        }
        law(k, valid, rc == 0, ok); k += 1;
    } } }
    var np: u8[>..] = []; format_base64url::encode_nopad("\xfb\xff", np);
    var npd: u8[>..] = []; let nok = format_base64url::decode_nopad(np[..], npd);
    law(k, true, nok, np[..] == "-_8" && npd[..] == "\xfb\xff" && format_base64url::encoded_len(2, false) == 3 && format_base64url::decoded_max_len(4) == 3 && format_base64url::is_valid_base64url(np[..], false, false));
}
