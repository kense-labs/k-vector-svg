namespace vector_svg_core;

import std;

inline fn find_sub(hay: const u8[:], needle: const u8[:]) -> i64 {
    if needle.len == 0 || needle.len > hay.len { return -1; }
    let lim = hay.len - needle.len + 1;
    for i in 0..lim {
        var ok = true;
        for j in 0..needle.len {
            let k = i + j;
            if k < 0 || k >= hay.len || hay[k] != needle[j] {
                ok = false;
                break;
            }
        }
        if ok { return i; }
    }
    return -1;
}

inline fn count_path_cmds(s: const u8[:]) -> i64 {
    var n: i64 = 0;
    for i in 0..s.len {
        let c = s[i];
        if c == 77 || c == 76 || c == 67 || c == 90 {
            n += 1;
        }
    }
    return n;
}
