---
name: t3-charts
description: Use when charting, plotting or visualizing data, only in T3 Code
---

# T3 Charts

T3 Code already has its own way to render pages in the thread, with `html_preview` and `html_render`, so follow its rules. On top of them, here are our tips and preferences for drawing charts.

If the `dataviz` skill is loaded as well, use its advice on chart forms and marks, but keep T3's `--chart-1` to `--chart-6` colours instead of its palette and skip its palette validator.

## Template

The template draws with [Recharts](https://recharts.org) loaded from a CDN and styled with T3's theme variables.

- Copy `chart.html` from this folder to the scratchpad and replace only the JSON in `<script id="chart-data">`. Leave the rest of the template untouched, so every chart looks the same.
- The JSON is `{ "type", "title", "subtitle", "x", "xType", "stacked", "unit", "series", "rows" }`:
  - `type`: one of the charts below.
  - `x`: the row field for the x axis, or the slice and spoke names. `xType`: `date` (ISO strings), `number` or `category`.
  - `series`: up to six `{ "key", "label" }` entries, coloured `--chart-1` to `--chart-6` in order.
  - `rows`: objects with the `x` field and one number per series key.
  - `stacked`: true to stack `area` and `bar` series.
  - `unit` (optional): added to values on the y axis and in tooltips, like `ms`, `kr` or `%`.
- Pass the copied file to `html_preview` and `html_render` by `path`.

## Chart Type

Be creative with picking the chart type that best represents your data. Consider the nature of your data, the message you want to convey, and the readability of the resulting chart.

- `area`: filled lines over an x axis, optionally stacked.
- `line`: plain lines over an x axis.
- `bar`: bars per x value, optionally stacked.
- `composed`: bars, lines and areas on one shared axis. Give each series a `"mark"` of `bar`, `line` or `area`.
- `scatter`: points on two numeric axes, one point per row and series. Use `xType` `number` or `date`.
- `pie`: slices of a whole, one slice per row, from the first series. Max 6 rows
- `donut`: a pie with a hole. Max 6 rows
- `radial`: concentric rings, one per row, from the first series. Max 6 rows
- `radar`: one polygon per series around spokes, one spoke per row.
- `treemap`: nested rectangles sized by value. Max 6 rows
- `funnel`: stacked stages narrowing by value. Max 6 rows

## Shape the data

- Aggregate before charting. Rows pass through context, so send a few hundred at most.
- When one series dwarfs the rest, chart it separately or leave it out and say so.
