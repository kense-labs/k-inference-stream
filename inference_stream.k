namespace inference_stream;

import std;
import .internal.inference_stream_core;

struct StreamState {
    cursor:    i64  = 0,
    eos_token: i64  = 2,
    done:      bool = false,
}

struct DeltaChunk {
    ok:         bool = false,
    rc:         i64  = 0,
    emitted:    i64  = 0,
    finished:   bool = false,
    last_token: i64  = -1,
}

inline fn stream_diagnostic(rc: i64) -> const u8[:] {
    if rc == 0 { return "ok"; }
    if rc == 1 { return "invalid chunk size or stream state"; }
    return "stream already finished";
}

inline fn next_delta(st: StreamState&, tokens: const i64[:], chunk_size: i64) -> DeltaChunk {
    if chunk_size < 1 || st.cursor < 0 {
        return DeltaChunk { ok: false, rc: 1, .. };
    }
    if st.done || st.cursor >= tokens.len {
        st.done = true;
        return DeltaChunk { ok: false, rc: 2, finished: true, .. };
    }
    let cur0 = st.cursor;
    let lim = inference_stream_core::min_i(cur0 + chunk_size, tokens.len);
    var count: i64 = 0;
    var last:  i64 = -1;
    var hit_eos = false;
    for i in cur0..lim {
        let tok = if i >= 0 && i < tokens.len { tokens[i] } else { 0 };
        count += 1;
        last = tok;
        st.cursor = i + 1;
        if tok == st.eos_token {
            hit_eos = true;
            break;
        }
    }
    if hit_eos || st.cursor >= tokens.len {
        st.done = true;
    }
    return DeltaChunk { ok: true, rc: 0, emitted: count, finished: st.done, last_token: last };
}
