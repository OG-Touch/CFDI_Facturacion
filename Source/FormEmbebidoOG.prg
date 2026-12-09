/*
 * Proyecto: CFDI_OREGANO
 * Fichero: FormEmbebidoOG.prg
 * Descripcion: Clase base para formularios embebidos en otro control
 *              (ModCobranzaPPD en la pestana 3 de SIA).
 * Fecha: 22/11/2026
 *
 * Igual que TSimulForm de Samples\FormInAForm de Xailer: el IDE genera el
 * .xfm con ::Super:CreateForm( .F. ), que TScrollingWinControl no tiene.
 * Va en su propio .prg para que el IDE pueda abrir los formularios que
 * heredan de ella.
 */

#include "Xailer.ch"

CLASS TFormEmbebidoOG FROM TScrollingWinControl
   METHOD CreateForm() VIRTUAL
ENDCLASS
