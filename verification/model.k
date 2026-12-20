import std;
import inference_stream from "..";

fn law(index: i64, expected: bool, actual: bool, post: bool) {
    print(index, " ", if expected { 1 } else { 0 }, " ", if actual { 1 } else { 0 }, " ", if post { 1 } else { 0 });
}

fn main() {
    var idx: i64 = 0;
    let toks = [5, 6, 2];
    for cur in 0..5 {
        for done_i in 0..2 {
            var st = inference_stream::StreamState { cursor: cur, eos_token: 2, done: done_i == 1 };
            let res = inference_stream::next_delta(st, toks[..], 2);
            let expected = done_i == 0 && cur < 3;
            let post = if expected {
                res.rc == 0 && res.emitted >= 1 && st.cursor == cur + res.emitted
            } else {
                res.rc == 2 && st.done
            };
            law(idx, expected, res.ok, post);
            idx += 1;
        }
    }
}
