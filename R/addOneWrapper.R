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

#' Add one
#'
#' This analysis just adds one to the input.   It's purpose is to show an easy example of how a manual input gets processed   by the backend, and returned.
#'   \
#'   \
#'   From the technical point of view, the most challenging part of JASP module   development is the communication between the QML interface and the R backend.
#'   \
#'   \
#'   Playing with the current JASP analysis while simultaneously inspecting the R   code in the files `./inst/qml/AddOne.qml` and `./R/examples.R` is a good   way to learn how this communication works.
#'
#' @param my_number, This is the number that will be used in the operation
#' @param ... options that are not an argument of this function: the options of an older version of the
#'   analysis, to be used together with `version`. They are upgraded to the options of this version.
addOne <- function(
          data = NULL,
          version = "1",
          my_number = 10,
          plotHeight = 320,
          plotWidth = 480,
          ...) {

   options <- mget(setdiff(names(formals(sys.function())), "..."), envir = environment(), inherits = FALSE)
   options <- c(options, list(...))
   if (!all(nzchar(names(options))) || anyDuplicated(names(options)))
      stop("The extra options given to addOne must be named, each name once.")
   if (...length() > 0L && missing(version))
      stop("addOne has no option ", paste(names(list(...)), collapse = ", "), ". Options of an older version need the `version` they were written for.")
   options[["data"]] <- NULL
   options[["version"]] <- NULL


   if (!jaspBase::jaspResultsCalledFromJasp() && !is.null(data)) {
      jaspBase::storeDataSet(data)
   }


   # Options not given in the call get their default from the form, which can depend on the other options.
   options <- options[names(options) %in% names(match.call())[-1L]]
   return(jaspBase::runWrappedAnalysis("jaspModuleTemplate", "addOne", "AddOne.qml", options, version, TRUE))
}