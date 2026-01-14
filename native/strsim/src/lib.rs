//! Rustler NIFs wrapping the strsim crate for string similarity metrics.

mod atoms {
    rustler::atoms! {
        different_length,
    }
}

// Fast versions (normal scheduler) for short strings
#[rustler::nif]
fn levenshtein_fast(a: &str, b: &str) -> usize {
    strsim::levenshtein(a, b)
}

#[rustler::nif]
fn normalized_levenshtein_fast(a: &str, b: &str) -> f64 {
    strsim::normalized_levenshtein(a, b)
}

#[rustler::nif]
fn damerau_levenshtein_fast(a: &str, b: &str) -> usize {
    strsim::damerau_levenshtein(a, b)
}

#[rustler::nif]
fn normalized_damerau_levenshtein_fast(a: &str, b: &str) -> f64 {
    strsim::normalized_damerau_levenshtein(a, b)
}

#[rustler::nif]
fn osa_distance_fast(a: &str, b: &str) -> usize {
    strsim::osa_distance(a, b)
}

// Dirty versions (DirtyCpu scheduler) for long strings
#[rustler::nif(schedule = "DirtyCpu")]
fn levenshtein_dirty(a: &str, b: &str) -> usize {
    strsim::levenshtein(a, b)
}

#[rustler::nif(schedule = "DirtyCpu")]
fn normalized_levenshtein_dirty(a: &str, b: &str) -> f64 {
    strsim::normalized_levenshtein(a, b)
}

#[rustler::nif(schedule = "DirtyCpu")]
fn damerau_levenshtein_dirty(a: &str, b: &str) -> usize {
    strsim::damerau_levenshtein(a, b)
}

#[rustler::nif(schedule = "DirtyCpu")]
fn normalized_damerau_levenshtein_dirty(a: &str, b: &str) -> f64 {
    strsim::normalized_damerau_levenshtein(a, b)
}

#[rustler::nif(schedule = "DirtyCpu")]
fn osa_distance_dirty(a: &str, b: &str) -> usize {
    strsim::osa_distance(a, b)
}

#[rustler::nif]
fn jaro(a: &str, b: &str) -> f64 {
    strsim::jaro(a, b)
}

#[rustler::nif]
fn jaro_winkler(a: &str, b: &str) -> f64 {
    strsim::jaro_winkler(a, b)
}

#[rustler::nif]
fn hamming(a: &str, b: &str) -> Result<usize, rustler::Atom> {
    strsim::hamming(a, b).map_err(|_| atoms::different_length())
}

#[rustler::nif]
fn sorensen_dice(a: &str, b: &str) -> f64 {
    strsim::sorensen_dice(a, b)
}

rustler::init!("Elixir.Strsim.Native");
