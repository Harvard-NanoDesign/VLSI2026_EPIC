/* ********************************************************************************
Organization     : Nano-Design Group, Harvard University
Address          : 150 Western Avenue, Allston, MA 02140, USA

File             : waveguide.il
Version          : 0.2.0, Wed Mar 26 2025
Description      : Callbacks file for waveguide

Technology       : HPH (Harvard Photonics)
Library          : WDM (Wavelength-Domain Multiplexing)

Created by       : Georgios Kyriazidis, gkyriazidis@g.haravard.edu
Last Modified by : Georgios Kyriazidis, gkyriazidis@g.haravard.edu

Changelog
    - v0.1.0: Initial release
    - v0.2.0: Added LVS callback
******************************************************************************* */


/*
    Creates instantiation of parametrizable cell

    Arguments:  object inst; Instance of object
    Return:     boolean
*/
procedure( WDMnetlistWaveguide(inst)
let( (formatter netlister termList wcount heater)

    ; Parameters
    wcount=atoi(nlGetParamStringValue(inst "wcount"))
    heater=(nlGetParamStringValue(inst "heater") == "TRUE")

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
    termList=append(termList '("Va" "Vb"))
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
    Creates LVS instantiation of parametrizable cell

    Arguments:  object inst; Instance of object
    Return:     boolean
*/
procedure( WDMlvsWaveguide(arg)
let( (formatter netlister model termList heater)

    ; Parameters
    wcount=arg->inst~>wcount
    heater=(arg->inst~>heater == "TRUE")

    formatter=arg->fd->fp
    if( heater then
        model = "waveheater"
        prefix_name = "M"
        termList=`(
            "Lin<0>" "Va" "Lout<0>" "Vb"
        )
    else
        model = "waveguide"
        prefix_name = "R"
        termList=`(
            "Lin<0>" "Lout<0>"
        )
    )

    HPHlvsPrintName(formatter prefix_name arg~>schName)
    HPHlvsPrintConnections(formatter arg->inst termList)
    ;HPHlvsPrintModel(formatter arg->sim->modelName)
    HPHlvsPrintModel(formatter model)
    HPHlvsPrintParams(formatter arg->sim arg)
    HPHlvsPrintTermination(formatter)

    t

) ; let
) ; procedure
