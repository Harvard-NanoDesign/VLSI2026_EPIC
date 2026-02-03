/* ********************************************************************************
Organization     : Nano-Design Group, Harvard University
Address          : 150 Western Avenue, Allston, MA 02140, USA

File             : d_coupler.il
Version          : 1.0.0, Wed Mar 26 2025
Description      : Symbol creation file for d_coupler

Technology       : HPH (Harvard Photonics)
Library          : WDM (Wavelength-Domain Multiplexing)

Created by       : Georgios Kyriazidis, gkyriazidis@g.haravard.edu
Last Modified by : Georgios Kyriazidis, gkyriazidis@g.haravard.edu

Changelog
    - v1.0.0: Initial release
******************************************************************************* */


load(strcat("/" buildString(reverse(cdr(reverse(parseString( simplifyFilename(get_filename(piport)) "/" )))) "/") "/" "utils.il"))


pcDefinePCell(
; target cellView
list(ddGetObj("wdm") "d_coupler" "symbol" "schematicSymbol")
(
;    (operation "string" "Splitter")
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

        dbCreateLine(pcCellView
            list("device" "drawing")
            list(-xmax:-0.02 xmax:-0.02)
        )
        dbCreateLine(pcCellView
            list("device" "drawing")
            list(-xmax:0.02 xmax:0.02)
        )

    ;Arrow
;    if( operation=="Splitter" then
;        dbCreateLine(pcCellView
;            list("device" "drawing")
;            list(-xmax:0.00 0.00:0.00)
;        )
        dbCreateLine(pcCellView
            list("device" "drawing")
            ;list(-0.015:-0.005 -0.005:0.00 -0.015:0.005)
            list(-0.035:-0.005 -0.02:0.00 -0.035:0.005)
        )
        dbCreateLine(pcCellView
            list("device" "drawing")
            list(xmax:0.02 0.00:0.00 xmax:-0.02)
        )
;    else ;operation=="Combiner"
        dbCreateLine(pcCellView
            list("device" "drawing")
            list(-xmax:0.02 0.00:0.00 -xmax:-0.02)
        )
;        dbCreateLine(pcCellView
;            list("device" "drawing")
;            list(0.00:0.00 xmax:0.00)
;        )
        dbCreateLine(pcCellView
            list("device" "drawing")
            ;list(0.005:-0.005 0.015:0.00 0.005:0.005)
            list(0.02:-0.005 0.035:0.00 0.02:0.005)
        )
;    )

    dbCreateLabel(pcCellView
        '("device" "drawing")
        0:0.03 "d_coupler" "lowerCenter"
        "R0" "stick"
        labelSize
    )
    ;----------------------------------------------------------------
    ; Pins
    ;----------------------------------------------------------------
    ; Lin
    xorg = -xmax
;    if( operation=="Splitter" then
;        yorg = 0
;        rectId = dbCreateRect(pcCellView
;            '("pin" "drawing")
;            list((xorg-pinRadius):(yorg-pinRadius) (xorg+pinRadius):(yorg+pinRadius))
;        )
;        sprintf(s "Lin<0:%d>" (2*wcount-1))
;        netId = dbCreateNet(pcCellView s)
;        dbCreateTerm(netId s "input")
;        dbCreatePin(netId rectId)
;        sprintf(s "cdsTerm(\"%s\")" s)
;        labelId = dbCreateLabel(pcCellView
;            '("annotate" "drawing8")
;            (xorg-labelMargin):yorg s "upperRight"
;            "R0" "stick"
;            labelSize
;        )
;        labelId~>labelType="ILLabel"
;        labelId = dbCreateLabel(pcCellView
;            '("device" "annotate")
;            (xorg+annMargin):yorg "RI" "centerCenter"
;            "R0" "stick"
;            labelSize
;        )
;        labelId~>labelType="NLPLabel"
;    else ;operation=="Combiner"
        yorg = -(ymax-0.02);
;        for( i 0 branches-1
        for( i 0 1
            rectId = dbCreateRect(pcCellView
                '("pin" "drawing")
                list((xorg-pinRadius):(yorg-pinRadius) (xorg+pinRadius):(yorg+pinRadius))
            )
            sprintf(s "Lin<%d:%d>" i*2*wcount ((i+1)*2*wcount-1))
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

            yorg = yorg+0.04
        )
;    )

    ; Lout
    xorg = xmax
;    if( operation=="Splitter" then
        yorg = -(ymax-0.02);
;        for( i 0 branches-1
        for( i 0 1
            rectId = dbCreateRect(pcCellView
                '("pin" "drawing")
                list((xorg-pinRadius):(yorg-pinRadius) (xorg+pinRadius):(yorg+pinRadius))
            )
            sprintf(s "Lout<%d:%d>" i*2*wcount ((i+1)*2*wcount-1))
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

            yorg = yorg+0.04
        )
;    else ;operation=="Combiner"
;        yorg = 0
;        rectId = dbCreateRect(pcCellView
;            '("pin" "drawing")
;            list((xorg-pinRadius):(yorg-pinRadius) (xorg+pinRadius):(yorg+pinRadius))
;        )
;        sprintf(s "Lout<0:%d>" (2*wcount-1))
;        netId = dbCreateNet(pcCellView s)
;        dbCreateTerm(netId s "output")
;        dbCreatePin(netId rectId)
;        sprintf(s "cdsTerm(\"%s\")" s)
;        labelId = dbCreateLabel(pcCellView
;            '("annotate" "drawing8")
;            (xorg+labelMargin):yorg s "upperLeft"
;            "R0" "stick"
;            labelSize
;        )
;        labelId~>labelType="ILLabel"
;        labelId = dbCreateLabel(pcCellView
;            '("device" "annotate")
;            (xorg-annMargin):yorg "RI" "centerCenter"
;            "R0" "stick"
;            labelSize
;        )
;        labelId~>labelType="NLPLabel"
;    )

) ;let
) ;pcDefinePCell
replicateSymbol("wdm" "d_coupler")
