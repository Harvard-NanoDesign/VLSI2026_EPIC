/* ********************************************************************************
Organization     : Nano-Design Group, Harvard University
Address          : 150 Western Avenue, Allston, MA 02140, USA

File             : mzi_multi.il
Version          : 0.2.0, Wed Mar 26 2025
Description      : Callbacks file for mzi_multi

Technology       : HPH (Harvard Photonics)
Library          : WDM (Wavelength-Domain Multiplexing)

Created by       : Georgios Kyriazidis, gkyriazidis@g.haravard.edu
Last Modified by : Georgios Kyriazidis, gkyriazidis@g.haravard.edu

Changelog
    - v0.1.0: Initial release
    - v0.2.0: Added LVS callback
******************************************************************************* */


/*
    Creates instantiation of parametrizable cell

    Arguments:  object inst; Instance of object
    Return:     boolean
*/
procedure( WDMnetlistMziMulti(inst)
let( (formatter netlister termList wcount branches segments connE signals)

    ; Parameters
    wcount=atoi(nlGetParamStringValue(inst "wcount"))
    branches=atoi(nlGetParamStringValue(inst "branches"))
    segments=atoi(nlGetParamStringValue(inst "segments"))
    connE=nlGetParamStringValue(inst "connE")

    if( connE == "TRUE" then
        signals = 2
    else
        signals = branches+1
    )


    formatter=nlGetFormatter(inst)
    netlister=nlGetNetlister(formatter)
    nlPrintInstComments(formatter inst)
    nlPrintIndentString(netlister)
    nlPrintInstName(formatter inst)

    ; Create Terminal List
    nlPrintString(netlister " ( ")
    termList=`(
        ,@dbProduceMemName(sprintf(nil "Lin<0:%d>"  2*wcount-1))
        ,@dbProduceMemName(sprintf(nil "Lout<0:%d>" 2*wcount-1))
        ,@dbProduceMemName(sprintf(nil "Vh<%d:0>"  (2*branches-1)))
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
    Creates LVS instantiation of parametrizable cell

    Arguments:  object inst; Instance of object
    Return:     boolean
*/
procedure( WDMlvsMziMulti(arg)
let( (formatter netlister model termList heater)

    ; Parameters
    wcount=arg->inst~>wcount
    branches=arg->inst~>branches
    segments=arg->inst~>segments
    connE=(arg->inst~>connE == "TRUE")
    heater=(arg->inst~>heater == "TRUE")
    tuner=(arg->inst~>tuner == "TRUE")

    formatter=arg->fd->fp
    termList=`(
        "Lin<0>"
        "Lout<0>"
        ,@dbProduceMemName(sprintf(nil "Ve<%d:0>"   segments*signals-1))
    )

    HPHlvsPrintName(formatter "X" arg~>schName)
    HPHlvsPrintConnections(formatter arg->inst termList)
    HPHlvsPrintModel(formatter arg->sim->modelName)
    HPHlvsPrintParams(formatter arg->sim arg)
    HPHlvsPrintTermination(formatter)

    t

) ; let
) ; procedure



/*
    Updates derived parameters of cell

    Arguments:  [optional] object inst; Instance of object
    Return:     null
*/
procedure( WDMcallbackMziMulti(@optional (inst nil))
let( (c0 wcenter ncenter nslope we lpre lext jtaper jsep imbalancer iradius idelta active segments smode bits sweights tuner tlen gls ecoef active ngroup)
    c0 = 299792458 ; m/s

    if( inst != nil
        cdfgData = inst
    )

    wcenter = float(evalstring(cdfgData->wcenter->value))
    ncenter = float(evalstring(cdfgData->ncenter->value))
    nslope = float(evalstring(cdfgData->nslope->value))
    we = float(evalstring(cdfgData->we->value))
    lpre = float(evalstring(cdfgData->lpre->value))
    lext = float(evalstring(cdfgData->lext->value))
    jtaper = float(evalstring(cdfgData->jtaper->value))
    jsep = float(evalstring(cdfgData->jsep->value))
    imbalancer = cdfgData->imbalancer->value
    iradius = float(evalstring(cdfgData->iradius->value))
    idelta = float(evalstring(cdfgData->idelta->value))
    active = float(evalstring(cdfgData->active->value))
    segments = cdfgData->segments->value
    smode = cdfgData->smode->value
    bits = cdfgData->bits->value
    sweights = HPHstringToFloatList(cdfgData->slist->value)
    tuner = cdfgData->tuner->value
    tlen = float(evalstring(cdfgData->tlen->value))
    gls = float(evalstring(cdfgData->gls->value))
    ecoef = float(evalstring(cdfgData->ecoef->value))

    active = WDMactiveEoMulti(active segments smode bits sweights)

    ; TODO: use group index?
    ngroup = ncenter

    cdfgData->vpi1->value = (wcenter / active) * (0.5 / ecoef)

    cdfgData->dl100->value = (c0 / ncenter) * (0.5 / 100e9)

    if( imbalancer && idelta > 0 then
        cdfgData->fsrpi1->value = (c0 / ncenter) * (0.5 / idelta)
    else
        cdfgData->fsrpi1->value = 1e999
    )

    cdfgData->length->value = WDMlengthEoMulti(active segments smode bits sweights tuner tlen gls lpre lext) + 4*(2*iradius) + 2*WDMlengthYJunction(we jtaper jsep)

    if( cdfgData->connE->value then
        cdfgData->signals->value = 2
    else
        cdfgData->signals->value = cdfgData->branches->value+1
    )

    t

) ; let
) ; procedure
