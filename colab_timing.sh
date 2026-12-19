#!/bin/bash
# Scratch timing job: both arms of the outer search (gradient-only vs exact Hessian) at the two
# gradient-only sites. Writes logs to colab-out/.
set -uo pipefail
mkdir -p colab-out
exec > >(tee colab-out/job.log) 2>&1
curl -sSf https://sh.rustup.rs | sh -s -- -y --profile minimal --default-toolchain none
. "$HOME/.cargo/env"
rustup show active-toolchain || rustup toolchain install
export CARGO_PROFILE_TEST_DEBUG=0 CARGO_PROFILE_DEV_DEBUG=0 CARGO_INCREMENTAL=0
nproc; free -g
echo "== build $(date -u +%T)"
time cargo test --locked -p gam-models --test suite --no-run || exit 3
time cargo test --locked --test suite --no-run || echo "root suite build failed"
echo "== runs $(date -u +%T)"
run() { # arm label pkg-args filter
  local arm=$1 label=$2; shift 2
  local hess=(); [ "$arm" = hess ] && hess=(GAM_SEARCH_HESSIAN=1)
  local start=$(date +%s.%N)
  env "${hess[@]}" RAYON_NUM_THREADS=4 timeout 2400 cargo test --locked "$@" -- --test-threads=1 --nocapture \
    > "colab-out/${label}-${arm}-r${rep}.log" 2>&1
  local status=$?
  echo "RESULT label=$label arm=$arm rep=$rep status=$status wall=$(echo "$(date +%s.%N) - $start" | bc)"
  grep -h "\[TIMING\]\|test result" "colab-out/${label}-${arm}-r${rep}.log" | sed "s/^/  /"
}
for rep in 1 2; do
  for arm in grad hess; do
    run $arm b2_linkwiggle -p gam-models --test suite timing_binomial_matern_linkwiggle
    run $arm b1_pinned3020 -p gam-models --test suite explicit_length_scale_is_pinned_in
    run $arm b1_radial979 --test suite radial_surfaces_of_the_risk_and_the_slope_are_recovered
    run $arm b1_score754 --test suite a_score_made_of_the_components_does_not_stop_a_fit_754
  done
done
echo "== done $(date -u +%T)"
