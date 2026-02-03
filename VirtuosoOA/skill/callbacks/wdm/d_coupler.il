/* ********************************************************************************
Organization     : Nano-Design Group, Harvard University
Address          : 150 Western Avenue, Allston, MA 02140, USA

File             : d_coupler.il
Version          : 0.1.0, Wed Mar 26 2025
Description      : Callbacks file for d_coupler

Technology       : HPH (Harvard Photonics)
Library          : WDM (Wavelength-Domain Multiplexing)

Created by       : Gage Hills, ghiils@g.haravard.edu
Last Modified by : Georgios Kyriazidis, gkyriazidis@g.haravard.edu

Changelog
    - v0.1.0: Initial release
******************************************************************************* */


/*
    Creates instantiation of parametrizable cell

    Arguments:  object inst; Instance of object
    Return:     boolean
*/
procedure( WDMnetlistDCoupler(inst)
let( (formatter netlister termList wcount)

    ; Parameters
    wcount=atoi(nlGetParamStringValue(inst "wcount"))


    formatter=nlGetFormatter(inst)
    netlister=nlGetNetlister(formatter)
    nlPrintInstComments(formatter inst)
    nlPrintIndentString(netlister)
    nlPrintInstName(formatter inst)

    ; Create Terminal List
    nlPrintString(netlister " ( ")
    termList=`(
        ,@dbProduceMemName(sprintf(nil "Lin<0:%d>"  2*2*wcount-1))
        ,@dbProduceMemName(sprintf(nil "Lout<0:%d>" 2*2*wcount-1))
    )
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
    Updates derived parameters of cell

    Arguments:  [optional] object inst; Instance of object
    Return:     null
*/
procedure( WDMcallbackDCoupler(@optional (inst nil))
let( (tau)

    if( inst != nil
        cdfgData = inst
    )

    tau = float(evalstring(cdfgData->tau->value))

    cdfgData->gamma->value = sqrt(1 - tau*tau)

    t

) ; let
) ; procedure
