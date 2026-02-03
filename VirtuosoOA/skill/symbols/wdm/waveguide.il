/* ********************************************************************************
Organization     : Nano-Design Group, Harvard University
Address          : 150 Western Avenue, Allston, MA 02140, USA

File             : mzi_multi.il
Version          : 0.1.0, Wed Mar 26 2025
Description      : Symbol creation file for waveguide

Technology       : HPH (Harvard Photonics)
Library          : WDM (Wavelength-Domain Multiplexing)

Created by       : Georgios Kyriazidis, gkyriazidis@g.haravard.edu
Last Modified by : Georgios Kyriazidis, gkyriazidis@g.haravard.edu

Changelog
    - v0.1.0: Initial release
******************************************************************************* */


load(strcat("/" buildString(reverse(cdr(reverse(parseString( simplifyFilename(get_filename(piport)) "/" )))) "/") "/" "../utils.il"))


pcDefinePCell(
; target cellView
list(ddGetObj("wdm") "waveguide" "symbol" "schematicSymbol")
(
    (wcount "int" 0)
    (heater "boolean" t)
)

let((pinRadius pinSpace labelSize labelId rectId netId)
    ;----------------------------------------------------------------
    ; Constants
    ;----------------------------------------------------------------
    pcCellView~>DBUPerUU=1000.0
    pcCellView~>userUnits="micron"

    xmax = 0.03
    ymax = 0.04

    pinRadius = 0.0038
    pinSpace = 0.02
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
        list( -(xmax+0.01):-(ymax+pinSpace) (xmax+0.01):(ymax+pinSpace) )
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
        0:0.015 "Waveguide" "lowerCenter"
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
    if( wcount==0 then
        sprintf(s "Lin")
    else
        sprintf(s "Lin<0:%d>" (2*wcount-1))
    )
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
    if( wcount==0 then
        sprintf(s "Lout")
    else
        sprintf(s "Lout<0:%d>" (2*wcount-1))
    )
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

    ; Heater
    if( heater then
        ; Va
        xorg = 0
        yorg = ymax
        rectId = dbCreateRect(pcCellView
            '("pin" "drawing")
            list((xorg-pinRadius):(yorg+pinSpace-pinRadius) (xorg+pinRadius):(yorg+pinSpace+pinRadius))
        )
        s = "Va"
        netId = dbCreateNet(pcCellView s)
        dbCreateTerm(netId s "inputOutput")
        dbCreatePin(netId rectId)
        sprintf(s "cdsTerm(\"%s\")" s)
        labelId = dbCreateLabel(pcCellView
            '("annotate" "drawing8")
            xorg:yorg s "lowerLeft"
            "R0" "stick"
            labelSize
        )
        labelId~>labelType="ILLabel"
        labelId = dbCreateLabel(pcCellView
            '("device" "annotate")
            xorg:(yorg-annMargin/2) "Va" "upperCenter"
            "R0" "stick"
            labelSize
        )
        labelId~>labelType="NLPLabel"
        dbCreateLine(pcCellView
            list("device" "drawing")
            list(xorg:yorg xorg:(yorg+pinSpace))
        )

        ; Vb
        xorg = 0
        yorg = -ymax
        rectId = dbCreateRect(pcCellView
            '("pin" "drawing")
            list((xorg-pinRadius):(yorg-pinSpace-pinRadius) (xorg+pinRadius):(yorg-pinSpace+pinRadius))
        )
        s = "Vb"
        netId = dbCreateNet(pcCellView s)
        dbCreateTerm(netId s "inputOutput")
        dbCreatePin(netId rectId)
        sprintf(s "cdsTerm(\"%s\")" s)
        labelId = dbCreateLabel(pcCellView
            '("annotate" "drawing8")
            xorg:yorg s "upperLeft"
            "R0" "stick"
            labelSize
        )
        labelId~>labelType="ILLabel"
        labelId = dbCreateLabel(pcCellView
            '("device" "annotate")
            xorg:(yorg+annMargin/2) "Vb" "lowerCenter"
            "R0" "stick"
            labelSize
        )
        labelId~>labelType="NLPLabel"
        dbCreateLine(pcCellView
            list("device" "drawing")
            list(xorg:yorg xorg:(yorg-pinSpace))
        )
    else
        dotId = dbCreateDot(pcCellView '("pin" "drawing") 0:ymax)
        ; Va
        s = "Va"
        netId = dbCreateNet(pcCellView s)
        dbCreateTerm(netId s "unused")
        dbCreatePin(netId dotId)

        dotId = dbCreateDot(pcCellView '("pin" "drawing") 0:-ymax)
        ; Vb
        s = "Vb"
        netId = dbCreateNet(pcCellView s)
        dbCreateTerm(netId s "unused")
        dbCreatePin(netId dotId)
    )
) ;let
) ;pcDefinePCell
replicateSymbol("wdm" "waveguide")
