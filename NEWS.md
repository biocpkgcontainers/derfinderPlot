# derfinderPlot 1.49.2

SIGNIFICANT USER-VISIBLE CHANGES

* `derfinderPlot` now uses `cli` and `rlang` for its error, warning, and other
messages, following the tidyverse style, as done in `biocthis` for
<https://github.com/lcolladotor/biocthis/issues/47>. The message from
`plotCluster()` about large windows now names the right argument,
`forceLarge`, instead of `forgeLarge`.

