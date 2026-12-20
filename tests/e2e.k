import std;
import inference_stream from "..";

fn main() {
    let toks = [10, 11, 2, 99];
    var st = inference_stream::StreamState { cursor: 0, eos_token: 2, done: false };
    let d1 = inference_stream::next_delta(st, toks[..], 2);
    assert(d1.ok && d1.emitted == 2 && !d1.finished && d1.last_token == 11);
    let d2 = inference_stream::next_delta(st, toks[..], 2);
    assert(d2.ok && d2.emitted == 1 && d2.finished && d2.last_token == 2);
    let d3 = inference_stream::next_delta(st, toks[..], 2);
    assert(!d3.ok && d3.rc == 2);
    assert(inference_stream::stream_diagnostic(d3.rc) == "stream already finished");

    let b1 = inference_stream::next_delta(st, toks[..], 0);
    assert(!b1.ok && b1.rc == 1);
    assert(inference_stream::stream_diagnostic(0) == "ok");
    assert(inference_stream::stream_diagnostic(1) == "invalid chunk size or stream state");
    print("E2E OK");
}
