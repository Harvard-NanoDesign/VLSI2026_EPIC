/* ********************************************************************************
Organization     : Nano-Design Group, Harvard University
Address          : 150 Western Avenue, Allston, MA 02140, USA

File             : mzi_multi.il
Version          : 0.1.0, Wed Mar 26 2025
Description      : Symbol creation file for mzi_multi;
                   Depicts a generic multi-arm
                   Mach-Zehnder Interferometer (MZI)

Technology       : HPH (Harvard Photonics)
Library          : WDM (Wavelength-Domain Multiplexing)

Created by       : Georgios Kyriazidis, gkyriazidis@g.haravard.edu
Last Modified by : Georgios Kyriazidis, gkyriazidis@g.haravard.edu

Changelog
    - v0.1.0: Initial release
******************************************************************************* */


load(strcat("/" buildString(reverse(cdr(reverse(parseString( simplifyFilename(get_filename(piport)) "/" )))) "/") "/" "utils.il"))

pcDefinePCell(
list(ddGetObj("wdm") "mzi_multi" "symbol" "schematicSymbol")
(
    (wcount "int" 1)
    (branches "int" 2)
    (heater "boolean" nil)
    (segments "int" 1)
    (tuner "boolean" nil)
    (connE "boolean" nil)
)
let( (pinRadius pinSpace labelSize labelId rectId netId)

    ;----------------------------------------------------------------
    ; Constants
    ;----------------------------------------------------------------
    pcCellView~>DBUPerUU=1000.0
    pcCellView~>userUnits="micron"

    if( connE then
        signals = 2
    else
        signals = branches+1
    )

    xmax = 0.07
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
        0:0.015 "mzi_multi" "lowerCenter"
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

    ; Vh (for heaters)
    if( heater then
        xorg = -0.04
        yorg = ymax
        rectId = dbCreateRect(pcCellView
            '("pin" "drawing")
            list((xorg-pinRadius):(yorg+pinSpace-pinRadius) (xorg+pinRadius):(yorg+pinSpace+pinRadius))
        )
        sprintf(s "Vh<%d:0>" (2*branches-1))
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
            xorg:(yorg-annMargin/2) "Vh" "upperCenter"
            "R0" "stick"
            labelSize
        )
        labelId~>labelType="NLPLabel"
        dbCreateLine(pcCellView
            list("device" "drawing")
            list(xorg:yorg xorg:(yorg+pinSpace))
        )
    else
        sprintf(s "Vh<%d:0>" (2*branches-1))
        netId = dbCreateNet(pcCellView s)
        dbCreateTerm(netId s "unused")
    )

    ; Ve (for electrodes)
    xorg = 0;
    yorg = ymax;
    rectId = dbCreateRect(pcCellView
        '("pin" "drawing")
        list((xorg-pinRadius):(yorg+pinSpace-pinRadius) (xorg+pinRadius):(yorg+pinSpace+pinRadius))
    )
    sprintf(s "Ve<%d:0>" (signals*segments-1))
    netId = dbCreateNet(pcCellView s)
    dbCreateTerm(netId s "input")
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
        xorg:(yorg-annMargin/2) "Ve" "upperCenter"
        "R0" "stick"
        labelSize
    )
    labelId~>labelType="NLPLabel"
    dbCreateLine(pcCellView
        list("device" "drawing")
        list(xorg:yorg xorg:(yorg+pinSpace))
    )

    ; Vt (for tuner)
    if( tuner then
        xorg = 0.04;
        yorg = ymax;
        rectId = dbCreateRect(pcCellView
            '("pin" "drawing")
            list((xorg-pinRadius):(yorg+pinSpace-pinRadius) (xorg+pinRadius):(yorg+pinSpace+pinRadius))
        )
        sprintf(s "Vt<%d:0>" (signals-1))
        netId = dbCreateNet(pcCellView s)
        dbCreateTerm(netId s "input")
        dbCreatePin(netId rectId)
        sprintf(s "cdsTerm(\"%s\")" s)
        labelId = dbCreateLabel(pcCellView
            '("annotate" "drawing8")
            xorg:yorg s "lowerLeft"
            "R0" "stick"
            labelSize
        )
        labelId~>labelType="ILLabel"
        sprintf(s "Vt")
        labelId = dbCreateLabel(pcCellView
            '("device" "annotate")
            xorg:(yorg-annMargin/2) s "upperCenter"
            "R0" "stick"
            labelSize
        )
        labelId~>labelType="NLPLabel"
        dbCreateLine(pcCellView
            list("device" "drawing")
            list(xorg:yorg xorg:(yorg+pinSpace))
        )

        ;if( connE then
        ;    sprintf(s "Vt<%d:%d>" branches signals)
        ;    ;sprintf(s "Vt<%d:0>" branches)
        ;    netId = dbCreateNet(pcCellView s)
        ;    dbCreateTerm(netId s "unused" 0)
        ;)
    else
        sprintf(s "Vt<%d:0>" (signals-1))
        netId = dbCreateNet(pcCellView s)
        dbCreateTerm(netId s "unused")
    )

    ; Vsub
    xorg = 0
    yorg = -ymax
    rectId = dbCreateRect(pcCellView
        '("pin" "drawing")
        list((xorg-pinRadius):(yorg-pinSpace-pinRadius) (xorg+pinRadius):(yorg-pinSpace+pinRadius))
    )
    s = "Vsub"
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
        xorg:(yorg+annMargin/2) "Vsub" "lowerCenter"
        "R0" "stick"
        labelSize
    )
    labelId~>labelType="NLPLabel"
    dbCreateLine(pcCellView
        list("device" "drawing")
        list(xorg:yorg xorg:(yorg-pinSpace))
    )

) ;let
) ;pcDefinePCell
replicateSymbol("wdm" "mzi_multi")


pcDefinePCell(
list(ddGetObj("wdm") "mzi_multi" "auCdl" "schematicSymbol")
(
    (wcount "int" 1)
    (branches "int" 2)
    (heater "boolean" nil)
    (segments "int" 1)
    (tuner "boolean" nil)
    (connE "boolean" nil)
)
let( (pinRadius pinSpace labelSize labelId rectId netId)

    ;----------------------------------------------------------------
    ; Constants
    ;----------------------------------------------------------------
    pcCellView~>DBUPerUU=1000.0
    pcCellView~>userUnits="micron"

    if( connE then
        signals = 2
    else
        signals = branches+1
    )

    xmax = 0.07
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
        0:0.015 "mzi_multi" "lowerCenter"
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
    s="Lin<0>"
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
    s="Lout<0>"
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

    ; Vh (for heaters)
    if( heater then
        xorg = -0.04
        yorg = ymax
        rectId = dbCreateRect(pcCellView
            '("pin" "drawing")
            list((xorg-pinRadius):(yorg+pinSpace-pinRadius) (xorg+pinRadius):(yorg+pinSpace+pinRadius))
        )
        sprintf(s "Vh<%d:0>" (2*branches-1))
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
            xorg:(yorg-annMargin/2) "Vh" "upperCenter"
            "R0" "stick"
            labelSize
        )
        labelId~>labelType="NLPLabel"
        dbCreateLine(pcCellView
            list("device" "drawing")
            list(xorg:yorg xorg:(yorg+pinSpace))
        )
    else
        ;sprintf(s "Vh<%d:0>" (2*branches-1))
        ;netId = dbCreateNet(pcCellView s)
        ;dbCreateTerm(netId s "unused")
    )

    ; Ve (for electrodes)
    xorg = 0;
    yorg = ymax;
    rectId = dbCreateRect(pcCellView
        '("pin" "drawing")
        list((xorg-pinRadius):(yorg+pinSpace-pinRadius) (xorg+pinRadius):(yorg+pinSpace+pinRadius))
    )
    sprintf(s "Ve<%d:0>" (signals*segments-1))
    netId = dbCreateNet(pcCellView s)
    dbCreateTerm(netId s "input")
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
        xorg:(yorg-annMargin/2) "Ve" "upperCenter"
        "R0" "stick"
        labelSize
    )
    labelId~>labelType="NLPLabel"
    dbCreateLine(pcCellView
        list("device" "drawing")
        list(xorg:yorg xorg:(yorg+pinSpace))
    )

    ; Vt (for tuner)
    if( tuner then
        xorg = 0.04;
        yorg = ymax;
        rectId = dbCreateRect(pcCellView
            '("pin" "drawing")
            list((xorg-pinRadius):(yorg+pinSpace-pinRadius) (xorg+pinRadius):(yorg+pinSpace+pinRadius))
        )
        sprintf(s "Vt<%d:0>" (signals-1))
        netId = dbCreateNet(pcCellView s)
        dbCreateTerm(netId s "input")
        dbCreatePin(netId rectId)
        sprintf(s "cdsTerm(\"%s\")" s)
        labelId = dbCreateLabel(pcCellView
            '("annotate" "drawing8")
            xorg:yorg s "lowerLeft"
            "R0" "stick"
            labelSize
        )
        labelId~>labelType="ILLabel"
        sprintf(s "Vt")
        labelId = dbCreateLabel(pcCellView
            '("device" "annotate")
            xorg:(yorg-annMargin/2) s "upperCenter"
            "R0" "stick"
            labelSize
        )
        labelId~>labelType="NLPLabel"
        dbCreateLine(pcCellView
            list("device" "drawing")
            list(xorg:yorg xorg:(yorg+pinSpace))
        )

        ;if( connE then
        ;    sprintf(s "Vt<%d:%d>" branches signals)
        ;    ;sprintf(s "Vt<%d:0>" branches)
        ;    netId = dbCreateNet(pcCellView s)
        ;    dbCreateTerm(netId s "unused" 0)
        ;)
    else
        ;sprintf(s "Vt<%d:0>" (signals-1))
        ;netId = dbCreateNet(pcCellView s)
        ;dbCreateTerm(netId s "unused")
    )

) ;let
) ;pcDefinePCell
