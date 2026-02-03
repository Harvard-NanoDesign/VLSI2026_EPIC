/* ********************************************************************************
Organization     : Nano-Design Group, Harvard University
Address          : 150 Western Avenue, Allston, MA 02140, USA

File             : phase_shifter.il
Version          : 1.0.0, Wed Mar 26 2025
Description      : Symbol creation file for phase shifter

Technology       : HPH (Harvard Photonics)
Library          : HPH (Technology Library)

Created by       : Georgios Kyriazidis, gkyriazidis@g.haravard.edu
Last Modified by : John Davis, johndavis@g.harvard.edu

Changelog
    - v1.0.0: Initial release
******************************************************************************* */


load(strcat("/" buildString(reverse(cdr(reverse(parseString( simplifyFilename(get_filename(piport)) "/" )))) "/") "/" "../utils.il"))


pcDefinePCell(
; target cellView
list(ddGetObj("hph") "phase_shifter" "symbol" "schematicSymbol")
(
    (wcount "int" 1)
    (isVcontrolled "boolean" nil)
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
        0:0.015 "Phase" "lowerCenter"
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

    ; Lout
    xorg = xmax
    yorg = 0
    rectId = dbCreateRect(pcCellView
        '("pin" "drawing")
        list((xorg-pinRadius):(yorg-pinRadius) (xorg+pinRadius):(yorg+pinRadius))
    )
    sprintf(s "Lout<0:%d>" (2*wcount-1))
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

    ; Vin
    if( isVcontrolled then
        xorg = 0.00
        yorg = ymax+0.02
        
        dbCreateLine(pcCellView
            list("device" "drawing")
            list(xorg:ymax xorg:yorg)
        )
        rectId = dbCreateRect(pcCellView
            '("pin" "drawing")
            list((xorg-pinRadius):(yorg-pinRadius) (xorg+pinRadius):(yorg+pinRadius))
        )
        sprintf(s "Vcontrol")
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
    else
        xorg = 0.00;
        yorg = ymax;
        dotId = dbCreateDot(pcCellView '("pin" "drawing") xorg:yorg)
        sprintf(s "Vcontrol")
        netId = dbCreateNet(pcCellView s)
        dbCreateTerm(netId s "unused")
        dbCreatePin(netId dotId)
    )
) ;let
) ;pcDefinePCell
replicateSymbol("hph" "phase_shifter")
