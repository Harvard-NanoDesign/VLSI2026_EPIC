/* ********************************************************************************
Organization     : Nano-Design Group, Harvard University
Address          : 150 Western Avenue, Allston, MA 02140, USA

File             : mat2x2.il
Version          : 1.0.0, Wed July 16 2025
Description      : Symbol creation file for mat2x2

Technology       : HPH (Harvard Photonics)
Library          : HPH (Technology Library)

Created by       : John Davis, jdavis@g.haravard.edu
Last Modified by : John Davis, jdavis@g.haravard.edu

Changelog
    - v1.0.0: Initial release
******************************************************************************* */


load(strcat("/" buildString(reverse(cdr(reverse(parseString( simplifyFilename(get_filename(piport)) "/" )))) "/") "/" "../utils.il"))

printf("DBG CONFIRM LOADED: developer/VirtuosoOA/skill/symbols/hph/mat2x2.il\n")

pcDefinePCell(
; target cellView
list(ddGetObj("hph") "mat2x2" "symbol" "schematicSymbol")
(
    (wcount "int" 1)
)

let((pinRadius labelSize labelId rectId netId)


    ;----------------------------------------------------------------
    ; Constants
    ;----------------------------------------------------------------
    pcCellView~>DBUPerUU=1000.0
    pcCellView~>userUnits="micron"

    xmax = 0.05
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
    ;Left
    dbCreateLine(pcCellView
        list("device" "drawing")
        ;list(-0.01:-0.01 0.01:0.00 -0.01:0.01)
        list(-0.015:-0.025 -0.02:-0.025 -0.02:0.005 -0.015:0.005)
    )

    ;Right
    dbCreateLine(pcCellView
        list("device" "drawing")
        ;list(-0.01:-0.01 0.01:0.00 -0.01:0.01)
        list(0.015:-0.025 0.02:-0.025 0.02:0.005 0.015:0.005)
    )

    ;Mat Labels
    dbCreateLabel(pcCellView
        '("device" "drawing")
        -0.015:0.0 "S11" "upperLeft"
        "R0" "stick"
        labelSize/2
    )

    dbCreateLabel(pcCellView
        '("device" "drawing")
        0.015:0.0 "S12" "upperRight"
        "R0" "stick"
        labelSize/2
    )

    dbCreateLabel(pcCellView
        '("device" "drawing")
        -0.015:-0.02 "S21" "lowerLeft"
        "R0" "stick"
        labelSize/2
    )

    dbCreateLabel(pcCellView
        '("device" "drawing")
        0.015:-0.02 "S22" "lowerRight"
        "R0" "stick"
        labelSize/2
    )


    ;Main text label
    dbCreateLabel(pcCellView
        '("device" "drawing")
        0:0.015 "mat2x2" "lowerCenter"
        "R0" "stick"
        labelSize
    )
    ;----------------------------------------------------------------
    ; Pins
    ;----------------------------------------------------------------
    ; Lin1
    xorg = -xmax
    yorg = 0.02
    rectId = dbCreateRect(pcCellView
        '("pin" "drawing")
        list((xorg-pinRadius):(yorg-pinRadius) (xorg+pinRadius):(yorg+pinRadius))
    )
    sprintf(s "Lin0<0:%d>" (2*wcount-1))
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

    ; Lin2
    xorg = -xmax
    yorg = -0.02
    rectId = dbCreateRect(pcCellView
        '("pin" "drawing")
        list((xorg-pinRadius):(yorg-pinRadius) (xorg+pinRadius):(yorg+pinRadius))
    )
    sprintf(s "Lin1<0:%d>" (2*wcount-1))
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

    ; Lout1
    xorg = xmax
    yorg = 0.02
    rectId = dbCreateRect(pcCellView
        '("pin" "drawing")
        list((xorg-pinRadius):(yorg-pinRadius) (xorg+pinRadius):(yorg+pinRadius))
    )
    sprintf(s "Lout0<0:%d>" (2*wcount-1))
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
        (xorg-annMargin):yorg "RI" "centerCenter"
        "R0" "stick"
        labelSize
    )
    labelId~>labelType="NLPLabel"

    ; Lout2
    xorg = xmax
    yorg = -0.02
    rectId = dbCreateRect(pcCellView
        '("pin" "drawing")
        list((xorg-pinRadius):(yorg-pinRadius) (xorg+pinRadius):(yorg+pinRadius))
    )
    sprintf(s "Lout1<0:%d>" (2*wcount-1))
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
        (xorg-annMargin):yorg "RI" "centerCenter"
        "R0" "stick"
        labelSize
    )
    labelId~>labelType="NLPLabel"

) ;let
) ;pcDefinePCell
replicateSymbol("hph" "mat2x2")