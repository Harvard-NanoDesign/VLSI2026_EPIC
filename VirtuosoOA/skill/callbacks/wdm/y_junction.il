/* ********************************************************************************
Organization     : Nano-Design Group, Harvard University
Address          : 150 Western Avenue, Allston, MA 02140, USA

File             : y_junction.il
Version          : 0.1.0, Wed Mar 26 2025
Description      : Callbacks file for y_junction

Technology       : HPH (Harvard Photonics)
Library          : WDM (Wavelength-Domain Multiplexing)

Created by       : Georgios Kyriazidis, gkyriazidis@g.haravard.edu
Last Modified by : Georgios Kyriazidis, gkyriazidis@g.haravard.edu

Changelog
    - v0.1.0: Initial release
******************************************************************************* */


/*
    Creates instantiation of parametrizable cell

    Arguments:  object inst; Instance of object
    Return:     boolean
*/
procedure( WDMnetlistYJunction(inst)
let( (formatter netlister termList operation wcount branches)

    ; Parameters
    operation=nlGetParamStringValue(inst "operation")
    wcount=atoi(nlGetParamStringValue(inst "wcount"))
    branches=atoi(nlGetParamStringValue(inst "branches"))


    formatter=nlGetFormatter(inst)
    netlister=nlGetNetlister(formatter)
    nlPrintInstComments(formatter inst)
    nlPrintIndentString(netlister)
    nlPrintInstName(formatter inst)

    ; Create Terminal List
    nlPrintString(netlister " ( ")
    (if operation=="Splitter" then
        termList=`(
            ,@dbProduceMemName(sprintf(nil "Lin<0:%d>"  2*wcount-1))
            ,@dbProduceMemName(sprintf(nil "Lout<0:%d>" branches*2*wcount-1))
        )
    else ;operation=="Combiner"
        termList=`(
            ,@dbProduceMemName(sprintf(nil "Lin<0:%d>"  branches*2*wcount-1))
            ,@dbProduceMemName(sprintf(nil "Lout<0:%d>" 2*wcount-1))
        )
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
    Calculates total length of y junction

    Arguments:  float gwg;    Gap of Waveguides
                float ltaper; Length of Taper
                float lsep;   Length of Seperator
    Return:     float
*/
procedure(WDMlengthYJunction(gwg ltaper lsep)
    cdfgData->length->value = ltaper + sqrt(gwg**2+lsep**2)
)


/*
    Updates derived parameters of cell

    Arguments:  [optional] object inst; Instance of object
    Return:     null
*/
procedure(WDMcallbackYJunction(@optional (cell nil))
let( (operation branches gwg ltaper lsep)

    if( cell != nil
        cdfgData = cell
    )

    operation = cdfgData->operation->value
    branches = cdfgData->branches->value
    gwg = cdfgData->gwg->value
    ltaper = float(evalstring(cdfgData->ltaper->value))
    lsep = float(evalstring(cdfgData->lsep->value))

    (if operation=="Splitter" then
        cdfgData->ports_in->value  = 1
        cdfgData->ports_out->value = branches
    else ;operation =="Combiner"
        cdfgData->ports_in->value  = branches
        cdfgData->ports_out->value = 1
    )

    cdfgData->length->value = WDMlengthYJunction(gwg ltaper lsep)

    t

) ; let
) ; procedure
