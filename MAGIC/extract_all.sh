#!/usr/bin/env bash
set -eu
cd "$(dirname "$0")"
mkdir -p logs
cells=(nand2 nand3 nand4 nand5 nor2 and2 or2 xor2 xnor2 aoi21 inv inverter inv_clk inv_out loadinv tg pg clg4 sum4 carry_gate dff cla4 cla4_reg cla8_base cla8_simd)
if [ "$#" -gt 0 ]; then cells=("$@"); fi
for cell in "${cells[@]}"; do
  test -f "$cell.mag"
  echo "Checking and extracting $cell"
  magic -dnull -noconsole -T ./SCN6M_DEEP_09.tech27 "$cell" > "logs/$cell.log" 2>&1 <<EOF
select top cell
drc check
drc catchup
drc count total
extract all
ext2spice format ngspice
ext2spice scale off
ext2spice hierarchy off
ext2spice cthresh 0
ext2spice rthresh 0
ext2spice
quit -noprompt
EOF
  grep -iE 'error|violation|drc|warning' "logs/$cell.log" | tail -15 || true
  if [ ! -s "$cell.spice" ]; then echo "No SPICE generated for $cell; inspect logs/$cell.log" >&2; exit 1; fi
done
echo 'Inspect all DRC logs; extraction success is NOT a DRC pass.'
