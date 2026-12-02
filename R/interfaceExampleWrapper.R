#
# Copyright (C) 2013-2025 University of Amsterdam
#
# This program is free software: you can redistribute it and/or modify
# it under the terms of the GNU General Public License as published by
# the Free Software Foundation, either version 2 of the License, or
# (at your option) any later version.
#
# This program is distributed in the hope that it will be useful,
# but WITHOUT ANY WARRANTY; without even the implied warranty of
# MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE.  See the
# GNU General Public License for more details.
#
# You should have received a copy of the GNU General Public License
# along with this program.  If not, see <http://www.gnu.org/licenses/>.
#

# This is a generated file. Don't change it!

#' Using the interface
#'
#' This analysis shows you different interface elements of JASP, such as tick marks, text boxes, ... \
#'   Its purpose is pedagogical, and its target audience is that of JASP module developers. \
#'   \
#'   From the technical point of view, the most challenging part of JASP module development is the communication between the QML interface and the R backend. \
#'   Playing with the current JASP analysis while simultaneously inspecting the R code in the files `./inst/qml/Interface.qml` and `./R/examples.R` is a good way to learn how this communication works. \
#'   \
#'   The source code is available at [github.com/jasp-stats/jaspModuleTemplate](https://github.com/jasp-stats/jaspModuleTemplate)
#'
#' @param my_ci, This is the number that will be used in the operation
#' @param my_double, This is the number that will be used in the operation
#' @param my_dropdown, This is a dropdown that can be used to select one of a list of options
#' @param my_integer, This is the number that will be used in the operation
#' @param my_percent, This is the number that will be used in the operation
#' @param my_slider, This is a slider that can be used to select a value in a range
#' @param my_text, This is a text field that can be used to input any text
#' @param my_tick_mark, This is a tick mark that can be used to control the flow of the analysis
#'    Defaults to \code{FALSE}.
#' @param ... options that are not an argument of this function: the options of an older version of the
#'   analysis, to be used together with `version`. They are upgraded to the options of this version.
interfaceExample <- function(
          data = NULL,
          version = "1",
          my_advanced_tick_mark = FALSE,
          my_ci = 0.95,
          my_double = 3.14,
          my_dropdown = "option 1",
          my_integer = 10,
          my_percent = 0.5,
          my_slider = 0.5,
          my_subordinate_tick_mark = FALSE,
          my_text = "Hello world!",
          my_tick_mark = FALSE,
          plotHeight = 320,
          plotWidth = 480,
          radio_buttons = "one value",
          ...) {

   options <- mget(setdiff(names(formals(sys.function())), "..."), envir = environment(), inherits = FALSE)
   options <- c(options, list(...))
   if (!all(nzchar(names(options))) || anyDuplicated(names(options)))
      stop("The extra options given to interfaceExample must be named, each name once.")
   if (...length() > 0L && missing(version))
      stop("interfaceExample has no option ", paste(names(list(...)), collapse = ", "), ". Options of an older version need the `version` they were written for.")
   options[["data"]] <- NULL
   options[["version"]] <- NULL


   if (!jaspBase::jaspResultsCalledFromJasp() && !is.null(data)) {
      jaspBase::storeDataSet(data)
   }

   optionsWithFormula <- c("my_dropdown")
   for (name in optionsWithFormula) {
      if ((name %in% optionsWithFormula) && inherits(options[[name]], "formula")) options[[name]] = jaspBase::jaspFormula(options[[name]], data)   }

   # Options not given in the call get their default from the form, which can depend on the other options.
   options <- options[names(options) %in% names(match.call())[-1L]]
   return(jaspBase::runWrappedAnalysis("jaspModuleTemplate", "interfaceExample", "Interface.qml", options, version, TRUE))
}