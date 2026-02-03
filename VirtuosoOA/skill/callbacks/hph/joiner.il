/* ********************************************************************************
Organization     : Nano-Design Group, Harvard University
Address          : 150 Western Avenue, Allston, MA 02140, USA

File             : joiner.il
Version          : 1.0.0, Wed Mar 26 2025
Description      : Callbacks file for joiner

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
procedure( HPHnetlistJoiner(inst)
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
    (if wcount>1 then
        termList=`(
            ,@dbProduceMemName(sprintf(nil "Lin_re<%d:0>" wcount-1))
            ,@dbProduceMemName(sprintf(nil "Lin_im<%d:0>" wcount-1))
            ,@dbProduceMemName(sprintf(nil "Lout<0:%d>" 2*wcount-1))
        )
    else
        termList=`(
            "Lin_re"
            "Lin_im"
            ,@dbProduceMemName("Lout<0:1>")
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
