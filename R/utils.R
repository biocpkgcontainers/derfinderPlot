#' Set an advanced argument
#'
#' @param name Name of the advanced argument to look for in ...
#' @param value The default value of the advanged argument
#' @keywords internal
#' @noRd
.advanced_argument <- function(name, value, ...) {
    args <- list(...)
    if (!name %in% names(args)) {
        return(value)
    } else {
        return(args[[name]])
    }
}

#' Remove duplicated columns from the layers of a ggbio plot
#'
#' ggbio's autoplot() for TxDb objects can create layers whose data has
#' duplicated columns (for example, two identical 'stepping' columns). Newer
#' versions of ggplot2 and rlang reject them, which makes ggbio::tracks()
#' fail. This keeps the first copy of each duplicated column.
#'
#' @param p A `GGbio` object or a `ggplot` object.
#' @return `p` with no duplicated columns in the data of its layers.
#' @keywords internal
#' @noRd
.dedup_layer_columns <- function(p) {
    gg <- if (methods::is(p, "GGbio")) p@ggplot else p
    for (i in seq_along(gg$layers)) {
        layer_data <- gg$layers[[i]]$data
        if (is.data.frame(layer_data) && anyDuplicated(names(layer_data))) {
            gg$layers[[i]]$data <-
                layer_data[, !duplicated(names(layer_data)), drop = FALSE]
        }
    }
    if (methods::is(p, "GGbio")) {
        p@ggplot <- gg
    } else {
        p <- gg
    }
    return(p)
}
