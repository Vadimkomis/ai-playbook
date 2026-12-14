#!/bin/sh
set -eu
: "${TLA2TOOLS_JAR:?Set TLA2TOOLS_JAR to a trusted tla2tools.jar path}"
model=${1:-"$(dirname "$0")/../assets/Workflow.tla"}
config="${model%.tla}.cfg"
metadata=$(mktemp -d "${TMPDIR:-/tmp}/tlc.XXXXXXXX")
exec java -cp "$TLA2TOOLS_JAR" tlc2.TLC -metadir "$metadata" -workers 1 -config "$config" "$model"
