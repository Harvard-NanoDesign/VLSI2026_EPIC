/* ********************************************************************************
Organization     : Nano-Design Group, Harvard University
Address          : 150 Western Avenue, Allston, MA 02140, USA

File             : cart2pol.il
Version          : 1.0.0, Wed Mar 26 2025
Description      : Symbol creation file for cart2pol

Technology       : HPH (Harvard Photonics)
Library          : HPH (Technology Library)

Created by       : Georgios Kyriazidis, gkyriazidis@g.haravard.edu
Last Modified by : Georgios Kyriazidis, gkyriazidis@g.haravard.edu

Changelog
    - v1.0.0: Initial release
******************************************************************************* */


load(strcat("/" buildString(reverse(cdr(reverse(parseString( simplifyFilename(get_filename(piport)) "/" )))) "/") "/" "utils.il"))


pcDefinePCell(
; target cellView
list(ddGetObj("hph") "cart2pol" "symbol" "schematicSymbol")
(
    (wcount "int" 1)
)

let((pinRadius labelSize labelId rectId netId)
    ;----------------------------------------------------------------
    ; Constants
    ;----------------------------------------------------------------
    pcCellView~>DBUPerUU=1000.0
    pcCellView~>userUnits="micron"

    xmax = 0.03
    ymax = 0.04

    pinRadius = 0.0038
    labelMargin = 0.005
    labelSize = 0.008
    annMargin = 0.01
    ;----------------------------------------------------------------
    ; Create outline
    ;----------------------------------------------------------------
    dbCreateRect(pcCellView
        '("device" "drawing")
        list( -xmax:-ymax xmax:ymax )
    )
    dbCreateRect(pcCellView
        '("instance" "drawing")
        list( -(xmax+0.01):-(ymax+0.01) (xmax+0.01):(ymax+0.01) )
    )
    ;----------------------------------------------------------------
    ; Labels
    ;----------------------------------------------------------------
    labelId = dbCreateLabel(pcCellView
        '("annotate" "drawing7")
        -xmax:(ymax+0.002) "cdsName()" "lowerLeft"
        "R0" "stick"
        labelSize
    )
    labelId~>labelType="ILLabel"
    ;----------------------------------------------------------------
    ; Markings
    ;----------------------------------------------------------------
    ;Arrow
    dbCreateLine(pcCellView
        list("device" "drawing")
        list(-xmax:0.00 xmax:0.00)
    )
    dbCreateLine(pcCellView
        list("device" "drawing")
        ;list(-0.01:-0.01 0.01:0.00 -0.01:0.01)
        list(-0.0075:-0.01 0.0075:0.00 -0.0075:0.01)
    )

    dbCreateLabel(pcCellView
        '("device" "drawing")
        0:0.015 "cart2pol" "lowerCenter"
        "R0" "stick"
        labelSize
    )
    ;----------------------------------------------------------------
    ; Pins
    ;----------------------------------------------------------------
    ; Lin
    xorg = -xmax
    yorg = 0
    rectId = dbCreateRect(pcCellView
        '("pin" "drawing")
        list((xorg-pinRadius):(yorg-pinRadius) (xorg+pinRadius):(yorg+pinRadius))
    )
    sprintf(s "Lin<0:%d>" (2*wcount-1))
    netId = dbCreateNet(pcCellView s)
    dbCreateTerm(netId s "input")
    dbCreatePin(netId rectId)
    sprintf(s "cdsTerm(\"%s\")" s)
    labelId = dbCreateLabel(pcCellView
        '("annotate" "drawing8")
        (xorg-labelMargin):yorg s "upperRight"
        "R0" "stick"
        labelSize
    )
    labelId~>labelType="ILLabel"
    labelId = dbCreateLabel(pcCellView
        '("device" "annotate")
        (xorg+annMargin):yorg "RI" "centerCenter"
        "R0" "stick"
        labelSize
    )
    labelId~>labelType="NLPLabel"

    ; Lout_am
    xorg = xmax
    yorg = 0.02
    rectId = dbCreateRect(pcCellView
        '("pin" "drawing")
        list((xorg-pinRadius):(yorg-pinRadius) (xorg+pinRadius):(yorg+pinRadius))
    )
    (if wcount>1 sprintf(s "Lout_am<%d:0>" (wcount-1)) sprintf(s "Lout_am"))
    netId = dbCreateNet(pcCellView s)
    dbCreateTerm(netId s "output")
    dbCreatePin(netId rectId)
    sprintf(s "cdsTerm(\"%s\")" s)
    labelId = dbCreateLabel(pcCellView
        '("annotate" "drawing8")
        (xorg+labelMargin):yorg s "upperLeft"
        "R0" "stick"
        labelSize
    )
    labelId~>labelType="ILLabel"
    labelId = dbCreateLabel(pcCellView
        '("device" "annotate")
        (xorg-annMargin):yorg "A" "centerCenter"
        "R0" "stick"
        labelSize
    )
    labelId~>labelType="NLPLabel"

    ; Lout_ph
    xorg = xmax
    yorg = -0.02
    rectId = dbCreateRect(pcCellView
        '("pin" "drawing")
        list((xorg-pinRadius):(yorg-pinRadius) (xorg+pinRadius):(yorg+pinRadius))
    )
    (if wcount>1 sprintf(s "Lout_ph<%d:0>" (wcount-1)) sprintf(s "Lout_ph"))
    netId = dbCreateNet(pcCellView s)
    dbCreateTerm(netId s "output")
    dbCreatePin(netId rectId)
    sprintf(s "cdsTerm(\"%s\")" s)
    labelId = dbCreateLabel(pcCellView
        '("annotate" "drawing8")
        (xorg+labelMargin):yorg s "upperLeft"
        "R0" "stick"
        labelSize
    )
    labelId~>labelType="ILLabel"
    labelId = dbCreateLabel(pcCellView
        '("device" "annotate")
        (xorg-annMargin):yorg "P" "centerCenter"
        "R0" "stick"
        labelSize
    )
    labelId~>labelType="NLPLabel"

) ;let
) ;pcDefinePCell
replicateSymbol("hph" "cart2pol")
