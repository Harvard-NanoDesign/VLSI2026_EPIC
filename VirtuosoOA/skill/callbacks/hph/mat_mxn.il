/* ********************************************************************************
Organization     : Nano-Design Group, Harvard University
Address          : 150 Western Avenue, Allston, MA 02140, USA

File             : mat_mxn.il
Version          : 1.0.0, Wed Mar 26 2025
Description      : Callbacks file for mat_mxn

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

printf("DBG CONFIRM LOADED: developer/VirtuosoOA/skill/callbacks/hph/mat_mxn.il\n")

procedure( HPHnetlistMatMxN(inst)
let( (formatter netlister termList wcount rows cols)

    ; Parameters
    wcount=atoi(nlGetParamStringValue(inst "wcount"))
    rows=atoi(nlGetParamStringValue(inst "nrows"))
    cols=atoi(nlGetParamStringValue(inst "ncols"))

    printf("Creating netlist for matmxn with wcount=%d, rows=%d, cols=%d\n" wcount rows cols)

    formatter=nlGetFormatter(inst)
    netlister=nlGetNetlister(formatter)
    nlPrintInstComments(formatter inst)
    nlPrintIndentString(netlister)
    nlPrintInstName(formatter inst)

    ; Create Terminal List
    nlPrintString(netlister " ( ")
    termList=`(
        ,@dbProduceMemName(sprintf(nil "Lin<0:%d>" 2*cols*wcount-1))
        ,@dbProduceMemName(sprintf(nil "Lout<0:%d>" 2*rows*wcount-1))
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
procedure( HPHcallbackMatMxN(@optional (inst nil))
let( (matrix)

    if( inst != nil
        cdfgData = inst
    )

    t

) ; let
) ; procedure