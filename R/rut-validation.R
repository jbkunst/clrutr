#' Validar un RUT completo mediante su digito verificador
#'
#' @param rut Vector de RUTs completos, con o sin puntos y guion.
#' @return Vector logico de la misma longitud que rut. Devuelve NA
#'   para entradas ausentes o vacias, y FALSE para formatos o digitos
#'   verificadores incorrectos.
#' @details Comprueba el formato y el calculo del digito verificador;
#'   no comprueba si el RUT ha sido asignado a una persona o entidad.
#' @examples
#' rut_is_valid(c("12.345.678-5", "121-k", "123-5", NA, ""))
#' @export
rut_is_valid <- function(rut) {

  purrr::map_lgl(rut, function(x) {

    if (is.na(x)) {
      return(NA)
    }

    if (is.numeric(x)) {
      if (!is.finite(x) || x != trunc(x)) {
        return(FALSE)
      }
      x <- format(x, scientific = FALSE, trim = TRUE)
    }

    texto <- toupper(trimws(as.character(x)))
    if (!nzchar(texto)) {
      return(NA)
    }

    # Revisar primero el formato: no convertir texto mal formado en un RUT valido.
    sin_puntos <- grepl("^[0-9]{1,9}-?[0-9K]$", texto)
    con_puntos <- grepl("^[0-9]{1,3}(\\.[0-9]{3}){1,2}-?[0-9K]$", texto)
    if (!sin_puntos && !con_puntos) {
      return(FALSE)
    }

    limpio <- gsub("[.-]", "", texto)
    rutnum <- substr(limpio, 1L, nchar(limpio) - 1L)
    dv <- substr(limpio, nchar(limpio), nchar(limpio))

    rutnum_dv(rutnum) == dv

  })

}
