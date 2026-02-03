/* ********************************************************************************
Organization     : Nano-Design Group, Harvard University
Address          : 150 Western Avenue, Allston, MA 02140, USA

File             : vcsel.il
Version          : 0.1.0, Sun Nov 16 2025
Description      : Callbacks file for VCSEL

Technology       : HPH (Harvard Photonics)
Library          : HPH (Technology Library)

Created by       : Georgios Kyriazidis, gkyriazidis@g.harvard.edu
Last Modified by : Georgios Kyriazidis, gkyriazidis@g.harvard.edu

Changelog
    - v0.1.0: Initial release
******************************************************************************* */


/*
    Creates instantiation of parametrizable cell

    Arguments:  object inst; Instance of object
    Return:     boolean
*/
procedure( HPHnetlistVCSEL(inst)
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
        ,@dbProduceMemName("Vp")
        ,@dbProduceMemName("Vn")
        ,@dbProduceMemName(sprintf(nil "Lout<0:%d>"  2*wcount-1))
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
