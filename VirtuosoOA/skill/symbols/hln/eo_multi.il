/* ********************************************************************************
Organization     : Nano-Design Group, Harvard University
Address          : 150 Western Avenue, Allston, MA 02140, USA

File             : hln_eo_multi.il
Version          : 0.1.0, Wed Mar 26 2025
Description      : Symbol creation file for hln.eo_multi;
                   Creates layout of a generic
                   multi-branch Electro-Optical Modulator (EOM)

Technology       : HPH (Harvard Photonics)
Library          : HLN (Harvard Lithium Niobate)

Created by       : Georgios Kyriazidis, gkyriazidis@g.haravard.edu
Last Modified by : Georgios Kyriazidis, gkyriazidis@g.haravard.edu

Changelog
    - v0.1.0: Initial release
******************************************************************************* */


load(strcat("/" buildString(reverse(cdr(reverse(parseString( simplifyFilename(get_filename(piport)) "/" )))) "/") "/" "../utils.il"))

pcDefinePCell(
list(ddGetObj("hln") "eo_multi" "symbol" "schematicSymbol")
(
    (wcount "int" 1)
    (branches "int" 1)
    (signals "int" 2)
    (segments "int" 1)
    (tuner "boolean" nil)
)

let( (pinRadius pinSpace labelSize labelId rectId netId)

    ;----------------------------------------------------------------
    ; Constants
    ;----------------------------------------------------------------
    pcCellView~>DBUPerUU=1000.0
    pcCellView~>userUnits="micron"

    xmax = 0.05;
    if( oddp(branches) then
        ymax = 0.00+((branches-1)/2)*0.04+0.02;
    else
        ymax = 0.02+(branches/2-1)*0.04+0.02;
    )
    ymax = max(ymax, 0.04);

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
        0:0.015 "eo_multi" "lowerCenter"
        "R0" "stick"
        labelSize
    )
    ;----------------------------------------------------------------
    ; Pins
    ;----------------------------------------------------------------
    ; Lin
    xorg = -xmax
    if( branches==1 then
        yorg = 0;
    else
        yorg = -(ymax-0.02);
    )
    for( i 0 branches-1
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

    ; Lout
    xorg = xmax
    if( branches==1 then
        yorg = 0;
    else
        yorg = -(ymax-0.02);
    )
    for( i 0 branches-1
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

    ; Ve (for electrodes)
    xorg = -0.02;
    yorg = ymax;
    rectId = dbCreateRect(pcCellView
        '("pin" "drawing")
        list((xorg-pinRadius):(yorg+pinSpace-pinRadius) (xorg+pinRadius):(yorg+pinSpace+pinRadius))
    )
    sprintf(s "Ve<%d:0>" (signals*segments-1))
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
    sprintf(s "Ve")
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

    ; Vt (for tuner)
    xorg = 0.02;
    yorg = ymax;
    if( tuner then
        xorg = 0.02;
        yorg = ymax;
        rectId = dbCreateRect(pcCellView
            '("pin" "drawing")
            list((xorg-pinRadius):(yorg+pinSpace-pinRadius) (xorg+pinRadius):(yorg+pinSpace+pinRadius))
        )
        sprintf(s "Vt<%d:0>" (signals-1))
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
    else
        dotId = dbCreateDot(pcCellView '("pin" "drawing") xorg:yorg)
        sprintf(s "Vt<%d:0>" (signals-1))
        netId = dbCreateNet(pcCellView s)
        dbCreateTerm(netId s "unused")
        dbCreatePin(netId dotId)
    )

    ; Vsub (for substrate)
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
replicateSymbol("hln" "eo_multi")
