#!/usr/bin/env bash
set -euo pipefail

partials_dir="${1:-src/partials}"
output_path="${2:-static/index.html}"
projects_dir="${3:-${partials_dir}/projects}"

if ! command -v html-minifier-next >/dev/null 2>&1; then
  echo "error: html-minifier-next is not installed or not in PATH."
  exit 1
fi

echo "Cat & minify HTML in ${partials_dir}..."
{
  cat "${partials_dir}/doctype.html" \
    "${partials_dir}/header.html" \
    "${partials_dir}/about.html" \
    "${partials_dir}/cv.html" \
    "${partials_dir}/copyright.html" \
    "${partials_dir}/colophon.html" \
    "${projects_dir}"/* \
    "${partials_dir}/footer.html" | html-minifier-next \
    --collapse-whitespace \
    --remove-comments \
    --remove-optional-tags \
    --remove-redundant-attributes \
    --remove-default-type-attributes \
    --use-short-doctype \
    --minify-css \
    --minify-js
} > "${output_path}"

echo "HTML deployed to ${output_path}"
