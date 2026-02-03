/* ********************************************************************************
Organization     : Nano-Design Group, Harvard University
Address          : 150 Western Avenue, Allston, MA 02140, USA

File             : mrr.il
Version          : 0.1.1, Wed Mar 26 2025
Description      : Callbacks file for mrr

Technology       : HPH (Harvard Photonics)
Library          : WDM (Wavelength-Domain Multiplexing)

Created by       : Gage Hills, ghills@g.haravard.edu
Last Modified by : Georgios Kyriazidis, gkyriazidis@g.haravard.edu

Changelog
    - v0.1.0: Initial release
    - v0.1.1: Fixed bugs in callback (loss, transmission)
******************************************************************************* */


/*
    Creates instantiation of parametrizable cell

    Arguments:  object inst; Instance of object
    Return:     boolean
*/
procedure( WDMnetlistMRR(inst)
let( (formatter netlister termList operation wcount)

    ; Parameters
    operation=nlGetParamStringValue(inst "operation")
    wcount=atoi(nlGetParamStringValue(inst "wcount"))


    formatter=nlGetFormatter(inst)
    netlister=nlGetNetlister(formatter)
    nlPrintInstComments(formatter inst)
    nlPrintIndentString(netlister)
    nlPrintInstName(formatter inst)

    ; Create Terminal List
    nlPrintString(netlister " ( ")
    (if operation=="SingleCoupled" then
        termList=`(
            ,@dbProduceMemName(sprintf(nil "Lin<0:%d>"   2*wcount-1))
            ,@dbProduceMemName(sprintf(nil "Lthru<0:%d>" 2*wcount-1))
        )
    else ; operation=="DoubleCoupled"
        termList=`(
            ,@dbProduceMemName(sprintf(nil "Lin<0:%d>"   2*wcount-1))
            ,@dbProduceMemName(sprintf(nil "Lthru<0:%d>" 2*wcount-1))
            ,@dbProduceMemName(sprintf(nil "Ladd<0:%d>"  2*wcount-1))
            ,@dbProduceMemName(sprintf(nil "Ldrop<0:%d>" 2*wcount-1))
        )
    )
    foreach(term termList
        nlPrintString(netlister nlGetTerminalSignalName(inst term) " ")
    )
    nlPrintString(netlister ") ")

    (if operation=="SingleCoupled" then
        nlPrintString(netlister "mrr_singlecoupled ")
    else ;operation=="DoubleCoupled"
        nlPrintString(netlister "mrr_doublecoupled ")
    )
    nlPrintInstParameters(formatter inst)


    t

) ; let
) ; procedure


/*
    Updates derived parameters of cell

    Arguments:  [optional] object inst; Instance of object
    Return:     null
*/
procedure( WDMcallbackMRR(@optional (inst nil))
let( (m c0 wcenter ncenter ecenter lmode loss lcoef loss_eff tau lstraight r3 length scale t2 t3 t4)

    defMathConstants('m)

    pi = m.PI
    c0 = 299792458 ; m/s

    if( inst != nil
        cdfgData = inst
    )

    wcenter = float(evalstring(cdfgData->wcenter->value))
    ecenter = float(evalstring(cdfgData->ecenter->value))
    ncenter = float(evalstring(cdfgData->ncenter->value))
    lmode = cdfgData->lmode->value
    loss = float(evalstring(cdfgData->loss->value))
    lcoef = float(evalstring(cdfgData->lcoef->value))
    tau = float(evalstring(cdfgData->tau->value))
    lstraight = float(evalstring(cdfgData->lstraight->value))
    r3 = float(evalstring(cdfgData->r3->value))

    cdfgData->gamma->value = sqrt(1 - tau**2)

    length = 2*lstraight + 2*pi*r3
    cdfgData->length->value = length

    loss_eff = loss;
    if( lmode == "None" then
        ;No action
    else if( lmode == "Manual" then
        ; No action
    else if( lmode == "Length" then
        loss_eff = loss_eff + lcoef*length*1e2
    else ;lmode == "Extinction"
        loss_eff = loss_eff - 20*log(exp( 2*pi/wcenter * ecenter * length ))
    )))
    attenuation = 1-pow(10, -loss_eff/20) ; divide by 20 since this is e-field
    
    scale = 1-attenuation
    t2 = pow(tau,2)
    t3 = pow(tau,3)
    t4 = pow(tau,4)

    ;Tmax = (1 + t4 - 2*t2 * sqrt(scale)) / (1 + t4 * scale - 2*t2 * sqrt(scale))
    ;Tmin = (1 + t4 - 2*t2 * sqrt(scale)) / (1 + t4 * scale + 2*t2 * sqrt(scale))
    Tmax = (1 + t4*scale + 2*t2*sqrt(scale)) / (1 + t4*scale + 2*t2*sqrt(scale))
    Tmin = (tau - tau*sqrt(scale))**2 / (1 - t2*sqrt(scale))**2
    cdfgData->Tmax->value = 10 * log10( Tmax )
    if( Tmin == 0 then
        cdfgData->Tmin->value = -99
    else
        cdfgData->Tmin->value = 10 * log10( Tmin )
    )

    ; TODO: group index
    cdfgData->l100->value = (c0 / ncenter) * (1.0 / 100e9)
    cdfgData->fsrmrr->value = (c0 / ncenter) * (1.0 / length)
    cdfgData->finessemrr->value = pi*sqrt(1-tau**2)/tau**2
    

    t

) ; let
) ; procedure
