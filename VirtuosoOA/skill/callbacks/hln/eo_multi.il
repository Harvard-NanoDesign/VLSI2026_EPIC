/* ********************************************************************************
Organization     : Nano-Design Group, Harvard University
Address          : 150 Western Avenue, Allston, MA 02140, USA

File             : eo_multi.il
Version          : 0.1.0, Mon Apr 28 2025
Description      : Callbacks file for hln.eo_multi

Technology       : HPH (Harvard Photonics)
Library          : HLN (Harvard Lithium Niobate)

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
procedure( HLNnetlistEoMulti(inst)
let( (formatter netlister termList wcount branches segments connE signals)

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
    termList=append(termList '("Vsub"))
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
                float   gls;          Spacing of segments
                float   lpre;         Length of waveguide prefix
                float   lext;         Length of waveguide extension
    Return:     float
*/
procedure( HLNlengthEoMulti(active segments smode bits sweights tuner tlen gls lpre lext)
let( (output)

    ;if( segments > 1 && smode == "Binary-Weighted" then
    ;    active = active*(1-1/(2.0**segments))
    ;)
    active = WDMactiveEoMulti(active segments smode bits sweights)
    if( tuner then
        output = active + tlen + (segments-0) * gls + lpre + lext
    else
        output = active + (segments-1) * gls + lpre + lext
    )

    output

) ; let
) ; procedure


/*
    Calculates length of index-th segment

    Arguments:  float   active;       Defined active length
                integer segments;     Number of segments
                string  smode;        Mode of segmentation. Supports {"Uniform","Binary-Weighted","Custom"}
                integer bits;         Number of control bits
                list<float> sweights; List representation of segment weights
                integer index;        Index of segment (starts from 1)
    Return:     float
*/
procedure( HLNsegmentEoMulti(active segments smode bits sweights index)
let( (output N pi)
    pi = 3.14159;

    if( segments == 1 then
        output = active
    else
        if( smode == "Uniform" then
            output = active/segments
        else
            if( smode == "Binary-Weighted" then
                output = active/2.0**index
            else
                if( smode == "Inverse-Sine" then
                    N = (2**bits)-1
                    output = active * (acos(sqrt((index-1.0)/(1.0*N)))-acos(sqrt((1.0*index)/(1.0*N)))) / (pi/2);
                else
                    if( index <= length(sweights) then
                        output = active*nthelem(index sweights)
                    else
                        output = active
                    )
                )
            )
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
procedure( HLNcallbackEoMulti(@optional (inst nil))
let( (lpre lext active segments smode bits sweights tuner tlen gls eoslope branches emode)

    if( inst != nil
        cdfgData = inst
    )

    lpre = float(evalstring(cdfgData->lpre->value))
    lext = float(evalstring(cdfgData->lext->value))
    active = float(evalstring(cdfgData->active->value))
    segments = cdfgData->segments->value
    smode = cdfgData->smode->value
    bits = cdfgData->bits->value
    sweights = HPHstringToFloatList(cdfgData->slist->value)
    tuner = cdfgData->tuner->value
    tlen = float(evalstring(cdfgData->tlen->value))
    gls = float(evalstring(cdfgData->gls->value))
    eoslope = float(evalstring(cdfgData->eoslope->value))
    branches = cdfgData->branches->value
    emode = cdfgData->emode->value

    cdfgData->length->value = HLNlengthEoMulti(active segments smode bits sweights tuner tlen gls lpre lext)

    if( branches == 1 then
        cdfgData->share->value = nil
        cdfgData->connE->value = nil
    )

    if( !cdfgData->share->value then
        cdfgData->connE->value = nil
    )

    if( emode == "Traveling" then
        cdfgData->connE->value = nil

        if( cdfgData->share->value then
            cdfgData->signals->value = 2*(branches+1)
        else
            cdfgData->signals->value = 2*2*branches
        )
    else
        if( cdfgData->connE->value then
            cdfgData->signals->value = 2
        else
            if( cdfgData->share->value then
                cdfgData->signals->value = branches+1
            else
                cdfgData->signals->value = 2*branches
            )
        )

        cdfgData->ucount->value = 1
    )

    cdfgData->eolist->value = sprintf(nil "%g" eoslope)

    t

) ; let
) ; procedure
