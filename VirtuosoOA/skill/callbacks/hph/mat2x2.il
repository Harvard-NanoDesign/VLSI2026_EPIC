/* ********************************************************************************
Organization     : Nano-Design Group, Harvard University
Address          : 150 Western Avenue, Allston, MA 02140, USA

File             : mat2x2.il
Version          : 1.0.0, Wed Mar 26 2025
Description      : Callbacks file for mat2x2

Technology       : HPH (Harvard Photonics)
Library          : HPH (Technology Library)

Created by       : John Davis, johndavis@g.harvard.edu
Last Modified by : John Davis, johndavis@g.harvard.edu

Changelog
    - v1.0.0: Initial release
******************************************************************************* */


/*
    Creates instantiation of parametrizable cell

    Arguments:  object inst; Instance of object
    Return:     boolean
*/

printf("DBG CONFIRM LOADED: developer/VirtuosoOA/skill/callbacks/hph/mat2x2.il\n")

procedure( HPHnetlistMat2x2(inst)
let( (formatter netlister termList wcount)

    ; Parameters
    wcount=atoi(nlGetParamStringValue(inst "wcount"))

    printf("Creating netlist for mat2x2 with wcount=%d\n" wcount)

    formatter=nlGetFormatter(inst)
    netlister=nlGetNetlister(formatter)
    nlPrintInstComments(formatter inst)
    nlPrintIndentString(netlister)
    nlPrintInstName(formatter inst)

    ; Create Terminal List
    nlPrintString(netlister " ( ")
    (if wcount>1 then
        termList=`(
            ,@dbProduceMemName(sprintf(nil "Lin0<0:%d>" 2*wcount-1))
            ,@dbProduceMemName(sprintf(nil "Lin1<0:%d>" 2*wcount-1))
            ,@dbProduceMemName(sprintf(nil "Lout0<0:%d>" 2*wcount-1))
            ,@dbProduceMemName(sprintf(nil "Lout1<0:%d>" 2*wcount-1))
        )
    else
        termList=`(
            ,@dbProduceMemName("Lin0<0:1>")
            ,@dbProduceMemName("Lin1<0:1>")
            ,@dbProduceMemName("Lout0<0:1>")
            ,@dbProduceMemName("Lout1<0:1>")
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
    Updates derived parameters of cell

    Arguments:  [optional] object inst; Instance of object
    Return:     null
*/
procedure( HPHcallbackMat2x2(@optional (inst nil))
let( (matrix)

    if( inst != nil
        cdfgData = inst
    )

    matrix = list(
        list( evalstring(cdfgData->s11->value) evalstring(cdfgData->s12->value) )
        list( evalstring(cdfgData->s21->value) evalstring(cdfgData->s22->value) )
    )

    t

) ; let
) ; procedure