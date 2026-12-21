namespace radix;
import std;
let B64U_LUT: i8[256] = [-1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, 62, -1, -1, 52, 53, 54, 55, 56, 57, 58, 59, 60, 61, -1, -1, -1, -1, -1, -1, -1, 0, 1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15, 16, 17, 18, 19, 20, 21, 22, 23, 24, 25, -1, -1, -1, -1, 63, -1, 26, 27, 28, 29, 30, 31, 32, 33, 34, 35, 36, 37, 38, 39, 40, 41, 42, 43, 44, 45, 46, 47, 48, 49, 50, 51, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1];
inline fn message(rc: i64) -> const u8[:] { if rc == 0 { return "ok"; } if rc == 1 { return "invalid character"; } if rc == 2 { return "invalid length or padding"; } if rc == 3 { return "nonzero tail bits"; } return "invalid options"; }

fn encode(src: const u8[:], alphabet: const u8[:], width: i64, quantum: i64, padded: bool, out: u8[>..]&) {
    let a = alphabet[0..64];
    var buf: u8[64] = [0; 64];
    var pos: i64    = 0;
    let n = src.len;
    while pos >= 0 && pos + 48 <= n {
        let sl = src[pos..pos + 48];
        for i in 16 {
            let b0 = sl[i * 3] as i64; let b1 = sl[i * 3 + 1] as i64; let b2 = sl[i * 3 + 2] as i64;
            let v = (b0 << 16) | (b1 << 8) | b2;
            buf[i * 4] = a[(v >> 18) & 63];
            buf[i * 4 + 1] = a[(v >> 12) & 63];
            buf[i * 4 + 2] = a[(v >> 6) & 63];
            buf[i * 4 + 3] = a[v & 63];
        }
        out.append(buf[..]);
        pos += 48;
    }
    var bi: i64 = 0;
    while pos >= 0 && pos + 3 <= n {
        let sl = src[pos..pos + 3];
        let v = ((sl[0] as i64) << 16) | ((sl[1] as i64) << 8) | (sl[2] as i64);
        buf[bi & 63] = a[(v >> 18) & 63]; buf[(bi + 1) & 63] = a[(v >> 12) & 63];
        buf[(bi + 2) & 63] = a[(v >> 6) & 63]; buf[(bi + 3) & 63] = a[v & 63];
        bi += 4; pos += 3;
    }
    if bi > 0 { out.append(buf[0..bi]); }
    let rem = n - pos;
    if rem == 1 && pos >= 0 && pos < n {
        let b0 = src[pos] as i64;
        var t: u8[4] = [a[(b0 >> 2) & 63], a[(b0 << 4) & 63], 61, 61];
        out.append(t[0..(if padded { 4 } else { 2 })]);
    } else if rem == 2 && pos >= 0 && pos + 2 <= n {
        let v = ((src[pos] as i64) << 8) | (src[pos + 1] as i64);
        var t: u8[4] = [a[(v >> 10) & 63], a[(v >> 4) & 63], a[(v << 2) & 63], 61];
        out.append(t[0..(if padded { 4 } else { 3 })]);
    }
}

fn decode(src: const u8[:], alphabet: const u8[:], width: i64, quantum: i64, padded: bool, fold: bool, wrapped: bool, out: u8[>..]&, line: i64&, col: i64&) -> i64 {
    let n = src.len;
    if !wrapped {
        var temp: u8[>..] = [];
        var buf:  u8[48]  = [0; 48];
        var p:    i64     = 0;
        while p >= 0 && p + 64 <= n && src[p + 63] != 61 {
            let sl = src[p..p + 64];
            var bad = false;
            for i in 16 {
                let x0 = B64U_LUT[sl[i * 4] as i64] as i64;
                let x1 = B64U_LUT[sl[i * 4 + 1] as i64] as i64;
                let x2 = B64U_LUT[sl[i * 4 + 2] as i64] as i64;
                let x3 = B64U_LUT[sl[i * 4 + 3] as i64] as i64;
                if (x0 | x1 | x2 | x3) < 0 { bad = true; break; }
                let v = (x0 << 18) | (x1 << 12) | (x2 << 6) | x3;
                buf[i * 3] = ((v >> 16) & 255) as! u8;
                buf[i * 3 + 1] = ((v >> 8) & 255) as! u8;
                buf[i * 3 + 2] = (v & 255) as! u8;
            }
            if bad { break; }
            temp.append(buf[..]);
            p += 64;
        }
        var bits = 0; var v = 0; var count = p; var padding = 0; var last_col = p;
        while p >= 0 && p < n {
            line = 1; col = p + 1; let c = src[p]; p += 1;
            if c == 61 {
                if !padded || (count & 3) == 0 || padding >= 4 - (count & 3) { return 2; }
                padding += 1; continue;
            }
            if padding != 0 { return 2; }
            let x = B64U_LUT[c as i64] as i64; if x < 0 { return 1; }
            last_col = p; count += 1; v = (v << 6) | x; bits += 6;
            if bits >= 8 { bits -= 8; temp.push((v >> bits) as! u8); v &= (1 << bits) - 1; }
        }
        line = 1; col = n + 1;
        if bits >= 6 || (padded && ((count + padding) & 3) != 0) { return 2; }
        if v != 0 { line = 1; col = last_col; return 3; }
        out.append(temp); return 0;
    }
    var bits = 0; var v = 0; var temp: u8[>..] = []; var count = 0; var padding = 0; var p = 0; var row = 1; var column = 1;
    var last_row = 1; var last_col = 1;
    while p >= 0 && p < n {
        line = row; col = column; let c = src[p]; p += 1;
        if c == 10 || c == 13 {
            if c == 13 && p < n && src[p] == 10 { p += 1; } row += 1; column = 1; continue;
        }
        column += 1;
        if c == 61 {
            if !padded || (count & 3) == 0 || padding >= 4 - (count & 3) { return 2; }
            padding += 1; continue;
        }
        if padding != 0 { return 2; } let x = B64U_LUT[c as i64] as i64; if x < 0 { return 1; }
        last_row = row; last_col = column - 1; count += 1; v = (v << 6) | x; bits += 6;
        if bits >= 8 { bits -= 8; temp.push((v >> bits) as! u8); v &= (1 << bits) - 1; }
    }
    line = row; col = column;
    if bits >= 6 || (padded && ((count + padding) & 3) != 0) { return 2; }
    if v != 0 { line = last_row; col = last_col; return 3; }
    out.append(temp); return 0;
}
