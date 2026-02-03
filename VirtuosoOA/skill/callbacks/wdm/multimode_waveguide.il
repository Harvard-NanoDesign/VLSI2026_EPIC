/* ********************************************************************************
Organization     : Nano-Design Group, Harvard University
Address          : 150 Western Avenue, Allston, MA 02140, USA

File             : multimode_waveguide.il
Version          : 0.2.0, Wed Mar 26 2025
Description      : Callbacks file for multimode waveguide

Technology       : HPH (Harvard Photonics)
Library          : WDM (Wavelength-Domain Multiplexing)

Created by       : John Davis, johndavis@g.harvard.edu
Last Modified by : John Davis, johndavis@g.harvard.edu

Changelog
    - v0.1.0: Initial release
******************************************************************************* */


/*
    Creates instantiation of parametrizable cell

    Arguments:  object inst; Instance of object
    Return:     boolean
*/
procedure( WDMnetlistMultimodeWaveguide(inst)
let( (formatter netlister termList wcount mode_count)

    ; Parameters
    wcount=atoi(nlGetParamStringValue(inst "wcount"))
    mode_count=atoi(nlGetParamStringValue(inst "mode_count"))

    formatter=nlGetFormatter(inst)
    netlister=nlGetNetlister(formatter)
    nlPrintInstComments(formatter inst)
    nlPrintIndentString(netlister)
    nlPrintInstName(formatter inst)

    ; Create Terminal List
    nlPrintString(netlister " ( ")
    termList=`(
        ,@dbProduceMemName(sprintf(nil "Lin<0:%d>"  2*wcount*mode_count-1))
        ,@dbProduceMemName(sprintf(nil "Lout<0:%d>" 2*wcount*mode_count-1))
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

