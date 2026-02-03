/* ********************************************************************************
Organization     : Nano-Design Group, Harvard University
Address          : 150 Western Avenue, Allston, MA 02140, USA

File             : grating_coupler.il
Version          : 0.1.0, Wed Mar 26 2025
Description      : Callbacks file for grating_coupler

Technology       : HPH (Harvard Photonics)
Library          : WDM (Wavelength-Domain Multiplexing)

Created by       : Gage Hills, ghills@g.haravard.edu
Last Modified by : Georgios Kyriazidis, gkyriazidis@g.haravard.edu

Changelog
    - v0.1.0: Initial release
******************************************************************************* */


/*
    Creates instantiation of parametrizable cell

    Arguments:  object inst; Instance of object
    Return:     boolean
*/
procedure( WDMnetlistGratingCoupler(inst)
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
    (if operation=="IntToExt" then
        ; NOTE: Lint comes first (Lext comes second)
        termList=`(
            ,@dbProduceMemName(sprintf(nil "Lint<0:%d>" 2*wcount-1))
            ,@dbProduceMemName(sprintf(nil "Lext<0:%d>" 2*wcount-1))
        )
    else ;operation=="ExtToInt"
        ; NOTE: Lext comes first (Lint comes second)
        termList=`(
            ,@dbProduceMemName(sprintf(nil "Lext<0:%d>" 2*wcount-1))
            ,@dbProduceMemName(sprintf(nil "Lint<0:%d>" 2*wcount-1))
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
