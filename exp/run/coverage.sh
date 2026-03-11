#!/bin/bash
#SBATCH --job-name=rnewcoverage
#SBATCH --partition=general1
#SBATCH --nodes=1 
#SBATCH --ntasks=80
#SBATCH --cpus-per-task=1
#SBATCH --mem-per-cpu=4000
#SBATCH --time=100:00:00
#SBATCH --no-requeue
#SBATCH --mail-type=FAIL

cargo build --release --bin coverage
BINARY="./target/release/coverage"

OUTPUTDIR="coverage"
mkdir -p $OUTPUTDIR

COMMON="--steps 40 --runs 10 --quit-early"

# Cycle
$BINARY $COMMON --nodes 8 --repetitions 500 --constraints Cycle 2>> "${OUTPUTDIR}/coverage.json"
$BINARY $COMMON --nodes 12 --repetitions 500 --constraints Cycle 2>> "${OUTPUTDIR}/coverage.json"
$BINARY $COMMON --nodes 16 --repetitions 500 --constraints Cycle 2>> "${OUTPUTDIR}/coverage.json"

$BINARY $COMMON --nodes 8 --repetitions 500 --constraints Cycle -R 2>> "${OUTPUTDIR}/coverage.json"
$BINARY $COMMON --nodes 12 --repetitions 500 --constraints Cycle -R 2>> "${OUTPUTDIR}/coverage.json"
$BINARY $COMMON --nodes 16 --repetitions 500 --constraints Cycle -R 2>> "${OUTPUTDIR}/coverage.json"
