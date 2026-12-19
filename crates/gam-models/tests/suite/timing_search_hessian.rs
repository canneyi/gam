//! Timing case for the flexible-link search with a learned length scale: a binomial fit with
//! `matern(x, z)` and `linkwiggle()` on the gam#3236 surface, response thresholded at 2.

use csv::StringRecord;
use gam_data::encode_recordswith_inferred_schema;
use gam_models::fit_orchestration::{FitConfig, fit_from_formula};

#[test]
fn timing_binomial_matern_linkwiggle() {
    let csv_text = include_str!("fixtures/matern_gamma_surface_3236_seed0.csv");
    let records = csv::Reader::from_reader(csv_text.as_bytes())
        .records()
        .map(|record| {
            let record = record.expect("fixture row");
            let y: f64 = record[0].parse().expect("y");
            StringRecord::from(vec![if y > 2.0 { "1" } else { "0" }, &record[1], &record[2]])
        })
        .collect();
    let headers = ["y", "x", "z"].map(str::to_string).to_vec();
    let data = encode_recordswith_inferred_schema(headers, records).expect("encode the rows");
    let config = FitConfig { family: Some("binomial".to_string()), ..FitConfig::default() };
    let started = std::time::Instant::now();
    let fit = fit_from_formula("y ~ matern(x, z) + linkwiggle()", &data, &config);
    eprintln!(
        "[TIMING] case=binomial_matern_linkwiggle total_secs={:.3} ok={}",
        started.elapsed().as_secs_f64(),
        fit.is_ok()
    );
    fit.unwrap_or_else(|error| panic!("the fit must reach a certified optimum: {error}"));
}
