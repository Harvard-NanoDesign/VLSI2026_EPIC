/* ********************************************************************************
Organization     : Nano-Design Group, Harvard University
Address          : 150 Western Avenue, Allston, MA 02140, USA

File             : grating_coupler.il
Version          : 0.1.0, Wed Mar 26 2025
Description      : Symbol creation file for grating_coupler

Technology       : HPH (Harvard Photonics)
Library          : WDM (Wavelength-Domain Multiplexing)

Created by       : Georgios Kyriazidis, gkyriazidis@g.haravard.edu
Last Modified by : Georgios Kyriazidis, gkyriazidis@g.haravard.edu

Changelog
    - v0.1.0: Initial release
******************************************************************************* */


load(strcat("/" buildString(reverse(cdr(reverse(parseString( simplifyFilename(get_filename(piport)) "/" )))) "/") "/" "utils.il"))


pcDefinePCell(
; target cellView
list(ddGetObj("wdm") "grating_coupler" "symbol" "schematicSymbol")
(
    ; operation, one of "IntToExt" or "ExtToInt"
    (operation "string" "IntToExt")
;    (branches "int" 2)
    (wcount "int" 1)
)

let((pinRadius pinSpace labelSize labelId rectId netId)
    ;----------------------------------------------------------------
    ; Constants
    ;----------------------------------------------------------------
    pcCellView~>DBUPerUU=1000.0
    pcCellView~>userUnits="micron"

    xmax = 0.04
;    if( oddp(branches) then
;        ymax = 0.00+((branches-1)/2)*0.04+0.02;
;    else
;        ymax = 0.02+(branches/2-1)*0.04+0.02;
;    )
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
    if( operation=="IntToExt" then
        dbCreateLine(pcCellView
            list("device" "drawing")
;            list(-xmax:0.00 0.00:0.00)
            list(-xmax:0.00 xmax:0.00)
        )
        dbCreateLine(pcCellView
            list("device" "drawing")
            ;list(-0.015:-0.005 -0.005:0.00 -0.015:0.005)
;            list(-0.02:-0.01 -0.005:0.00 -0.02:0.01)
            list(0.005:-0.01 0.02:0.00 0.005:0.01)
        )
;        dbCreateLine(pcCellView
;            list("device" "drawing")
;            list(xmax:0.02 0.00:0.00 xmax:-0.02)
;        )
    else ;operation=="ExtToInt"
;        dbCreateLine(pcCellView
;            list("device" "drawing")
;            list(-xmax:0.02 0.00:0.00 -xmax:-0.02)
;        )
        dbCreateLine(pcCellView
            list("device" "drawing")
;            list(0.00:0.00 xmax:0.00)
            list(-xmax:0.00 xmax:0.00)
        )
        dbCreateLine(pcCellView
            list("device" "drawing")
            ;list(0.005:-0.005 0.015:0.00 0.005:0.005)
;            list(0.005:-0.01 0.02:0.00 0.005:0.01)
;            list(-0.02:-0.01 -0.005:0.00 -0.02:0.01)
            list(-0.005:-0.01 -0.02:0.00 -0.005:0.01)
        )
    )

    dbCreateLabel(pcCellView
        '("device" "drawing")
;        0:0.03 "grating_couler" "lowerCenter"
        0:0.03 "grating" "lowerCenter"
        "R0" "stick"
        labelSize
    )
    ;----------------------------------------------------------------
    ; Pins
    ;----------------------------------------------------------------
    ; Lint
    xorg = -xmax
;    if( operation=="Splitter" then
        yorg = 0
        rectId = dbCreateRect(pcCellView
            '("pin" "drawing")
            list((xorg-pinRadius):(yorg-pinRadius) (xorg+pinRadius):(yorg+pinRadius))
        )
        sprintf(s "Lint<0:%d>" (2*wcount-1))
        netId = dbCreateNet(pcCellView s)
;        dbCreateTerm(netId s "input")
        dbCreateTerm(netId s "inputOutput")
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

        labelId = dbCreateLabel(pcCellView
            '("device" "annotate")
            (xorg+annMargin+0.005):(yorg-0.015) "Lint" "centerCenter"
            "R0" "stick"
            labelSize
        )
        labelId~>labelType="NLPLabel"
;    else ;operation=="Combiner"
;        yorg = -(ymax-0.02);
;        for( i 0 branches-1
;            rectId = dbCreateRect(pcCellView
;                '("pin" "drawing")
;                list((xorg-pinRadius):(yorg-pinRadius) (xorg+pinRadius):(yorg+pinRadius))
;            )
;            sprintf(s "Lin<%d:%d>" i*2*wcount ((i+1)*2*wcount-1))
;            netId = dbCreateNet(pcCellView s)
;            dbCreateTerm(netId s "input")
;            dbCreatePin(netId rectId)
;            sprintf(s "cdsTerm(\"%s\")" s)
;            labelId = dbCreateLabel(pcCellView
;                '("annotate" "drawing8")
;                (xorg-labelMargin):yorg s "upperRight"
;                "R0" "stick"
;                labelSize
;            )
;            labelId~>labelType="ILLabel"
;            labelId = dbCreateLabel(pcCellView
;                '("device" "annotate")
;                (xorg+annMargin):yorg "RI" "centerCenter"
;                "R0" "stick"
;                labelSize
;            )
;            labelId~>labelType="NLPLabel"
;
;            yorg = yorg+0.04
;        )
;    )

    ; Lext
    xorg = xmax
;    if( operation=="Splitter" then
;        yorg = -(ymax-0.02);
;        for( i 0 branches-1
;            rectId = dbCreateRect(pcCellView
;                '("pin" "drawing")
;                list((xorg-pinRadius):(yorg-pinRadius) (xorg+pinRadius):(yorg+pinRadius))
;            )
;            sprintf(s "Lout<%d:%d>" i*2*wcount ((i+1)*2*wcount-1))
;            netId = dbCreateNet(pcCellView s)
;            dbCreateTerm(netId s "output")
;            dbCreatePin(netId rectId)
;            sprintf(s "cdsTerm(\"%s\")" s)
;            labelId = dbCreateLabel(pcCellView
;                '("annotate" "drawing8")
;                (xorg+labelMargin):yorg s "upperLeft"
;                "R0" "stick"
;                labelSize
;            )
;            labelId~>labelType="ILLabel"
;            labelId = dbCreateLabel(pcCellView
;                '("device" "annotate")
;                (xorg-annMargin):yorg "RI" "centerCenter"
;                "R0" "stick"
;                labelSize
;            )
;            labelId~>labelType="NLPLabel"
;
;            yorg = yorg+0.04
;        )
;    else ;operation=="Combiner"
        yorg = 0
        rectId = dbCreateRect(pcCellView
            '("pin" "drawing")
            list((xorg-pinRadius):(yorg-pinRadius) (xorg+pinRadius):(yorg+pinRadius))
        )
        sprintf(s "Lext<0:%d>" (2*wcount-1))
        netId = dbCreateNet(pcCellView s)
;        dbCreateTerm(netId s "output")
        dbCreateTerm(netId s "inputOutput")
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

        labelId = dbCreateLabel(pcCellView
            '("device" "annotate")
            (xorg-annMargin-0.005):(yorg-0.015) "Lext" "centerCenter"
            "R0" "stick"
            labelSize
        )
        labelId~>labelType="NLPLabel"
;    )

) ;let
) ;pcDefinePCell
replicateSymbol("wdm" "grating_coupler")
