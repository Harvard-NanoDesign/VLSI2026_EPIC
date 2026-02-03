/* ********************************************************************************
Organization     : Nano-Design Group, Harvard University
Address          : 150 Western Avenue, Allston, MA 02140, USA

File             : eo_multi.il
Version          : 0.1.0, Wed Mar 26 2025
Description      : Callbacks file for eo_multi

Technology       : HPH (Harvard Photonics)
Library          : WDM (Wavelength-Domain Multiplexing)

Created by       : Gage Hills, ghills@g.harvard.edu
Last Modified by : Georgios Kyriazidis, gkyriazidis@g.harvard.edu

Changelog
    - v0.1.0: Initial release
******************************************************************************* */


/*
    Creates instantiation of parametrizable cell

    Arguments:  object inst; Instance of object
    Return:     boolean
*/
procedure( WDMnetlistEoMulti(inst)
let( (formatter netlister termList wcount branches segments signals)

    ; Parameters
    wcount=atoi(nlGetParamStringValue(inst "wcount"))
    branches=atoi(nlGetParamStringValue(inst "branches"))
    segments=atoi(nlGetParamStringValue(inst "segments"))
    signals=atoi(nlGetParamStringValue(inst "signals"))

    formatter=nlGetFormatter(inst)
    netlister=nlGetNetlister(formatter)
    nlPrintInstComments(formatter inst)
    nlPrintIndentString(netlister)
    nlPrintInstName(formatter inst)

    ; Create Terminal List
    nlPrintString(netlister " ( ")
    termList=`(
        ,@dbProduceMemName(sprintf(nil "Lin<0:%d>"  branches*2*wcount-1))
        ,@dbProduceMemName(sprintf(nil "Lout<0:%d>" branches*2*wcount-1))
        ,@dbProduceMemName(sprintf(nil "Ve<%d:0>"   segments*signals-1))
        ,@dbProduceMemName(sprintf(nil "Vt<%d:0>"   signals-1))
    )
    ;termList=append(termList '("Vsub"))
    foreach(term termList
        nlPrintString(netlister nlGetTerminalSignalName(inst term) " ")
    )
    nlPrintString(netlister ") ")

    nlPrintModelName(formatter inst)
    nlPrintInstParameters(formatter inst)


    t

) ; let
) ; procedure


/*
    Calculates total length of modulator

    Arguments:  float   active;       Defined active length
                integer segments;     Number of segments
                string  smode;        Mode of segmentation. Supports {"Uniform","Binary-Weighted","Custom"}
                integer bits;         Number of control bits
                list<float> sweights; List representation of segment weights
                boolean tuner;        Presence of tuning segment
                float   tlen;         Length of tuning segment
                float   lpre;         Length of waveguide prefix
                float   lext;         Length of waveguide extension
    Return:     float
*/
procedure( WDMlengthEoMulti(active segments smode bits sweights tuner tlen lpre lext)
let( (output)

    ;if( segments > 1 && smode == "Binary-Weighted" then
    ;    active = active*(1-1/(2.0**segments))
    ;)
    active = WDMactiveEoMulti(active segments smode bits sweights)
    if( tuner then
        output = active + tlen + lpre + lext
    else
        output = active + lpre + lext
    )

    output

) ; let
) ; procedure


/*
    Calculates total effective active length of modulator

    Arguments:  float   active;       Defined active length
                integer segments;     Number of segments
                string  smode;        Mode of segmentation. Supports {"Uniform","Binary-Weighted","Custom"}
                integer bits;         Number of control bits
                list<float> sweights; List representation of segment weights
    Return:     float
*/
procedure( WDMactiveEoMulti(active segments smode bits sweights)
let( (output)

    output = active
    if( segments > 1 && smode == "Binary-Weighted" then
        output = active*(1-1/(2.0**segments))
    )
    if( segments > 1 && smode == "Custom" then
        output = 0
        foreach( weight sweights
            output = output + active*weight
        )
    )

    output

) ; let
) ; procedure


/*
    Updates derived parameters of cell

    Arguments:  [optional] object inst; Instance of object
    Return:     null
*/
procedure( WDMcallbackEoMulti(@optional (inst nil))
let( (result lpre lext active segments smode bits sweights tuner tlen gls)

    if( inst != nil
        cdfgData = inst
    )

    (result = errset(
        (progn

            lpre = float(evalstring(cdfgData->lpre->value))
            lext = float(evalstring(cdfgData->lext->value))
            active = float(evalstring(cdfgData->active->value))
            segments = cdfgData->segments->value
            smode = cdfgData->smode->value
            bits = cdfgData->bits->value
            sweights = HPHstringToFloatList(cdfgData->slist->value)
            tuner = cdfgData->tuner->value
            tlen = float(evalstring(cdfgData->tlen->value))

            cdfgData->length->value = WDMlengthEoMulti(active segments smode bits sweights tuner tlen lpre lext)

            if( cdfgData->share->value then
                cdfgData->signals->value = cdfgData->branches->value+1
            else
                cdfgData->signals->value = 2*cdfgData->branches->value
            )

            ;t

        )
        t
    ))

    (when (null result)
        (printf "Error in WDMcallbackEoMulti\n")
    )

) ; let
) ; procedure
