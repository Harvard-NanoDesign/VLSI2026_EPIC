/* ********************************************************************************
Organization     : Nano-Design Group, Harvard University
Address          : 150 Western Avenue, Allston, MA 02140, USA

File             : resonator.il
Version          : 1.0.0, Wed Mar 26 2025
Description      : Callbacks file for resonator

Technology       : HPH (Harvard Photonics)
Library          : HPH (Technology Library)

Created by       : Georgios Kyriazidis, gkyriazidis@g.haravard.edu
Last Modified by : Georgios Kyriazidis, gkyriazidis@g.haravard.edu

Changelog
    - v1.0.0: Initial release
******************************************************************************* */


/*
    Creates instantiation of parametrizable cell

    Arguments:  object inst; Instance of object
    Return:     boolean
*/
procedure( HPHnetlistResonator(inst)
let( (formatter netlister termList wcount control)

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
        ,@dbProduceMemName(sprintf(nil "Lin<0:%d>"  2*wcount-1))
        ,@dbProduceMemName(sprintf(nil "Lout<0:%d>" 2*wcount-1))
    )
    termList=append(termList '("Vp" "Vn"))
    foreach(term termList
        nlPrintString(netlister nlGetTerminalSignalName(inst term) " ")
    )
    nlPrintString(netlister ") ")

    nlPrintModelName(formatter inst)
    nlPrintInstParameters(formatter inst)


    t

) ; let
) ; procedure
