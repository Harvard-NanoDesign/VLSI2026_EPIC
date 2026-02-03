/* ********************************************************************************
Organization     : Nano-Design Group, Harvard University
Address          : 150 Western Avenue, Allston, MA 02140, USA

File             : resonator.il
Version          : 1.0.0, Wed Mar 26 2025
Description      : CDF creation file for resonator

Technology       : HPH (Harvard Photonics)
Library          : HPH (Technology Library)

Created by       : Georgios Kyriazidis, gkyriazidis@g.haravard.edu
Last Modified by : Georgios Kyriazidis, gkyriazidis@g.haravard.edu

Changelog
    - v1.0.0: Initial release
******************************************************************************* */


let( ( libId cellId cdfId )
    unless( cellId = ddGetObj( "hph" "resonator" )
        error( "Could not get cell" )
    )
    when( cdfId = cdfGetBaseCellCDF( cellId )
        cdfDeleteCDF( cdfId )
    )
    cdfId = cdfCreateBaseCellCDF( cellId )


    ; ==================================================
    ; "Component Parameters" tab
    ; --------------------------------------------------

    cdfCreateParam( cdfId
        ?name             "wcount"
        ?prompt           "Number of Wavelengths"
        ?type             "int"
        ?defValue         1
        ?storeDefault     "yes"
        ?callback         nil
        ?display          nil
        ?dontSave         nil
        ?editable         nil
        ?use              nil
        ?description      nil
    )
    cdfCreateParam( cdfId
        ?name             "wcenter"
        ?prompt           "Center Wavelength [m]"
        ?type             "string"
        ?defValue         "1550e-9"
        ?storeDefault     "yes"
        ?parseAsCEL       "yes"
        ?parseAsNumber    "no"
        ?units            nil
        ?callback         nil
        ?display          nil
        ?dontSave         nil
        ?editable         nil
        ?use              nil
        ?description      nil
    )
    cdfCreateParam( cdfId
        ?name             "fsr"
        ?prompt           "Free Spectral Range [Hz]"
        ?type             "string"
        ?defValue         "100G"
        ?storeDefault     "yes"
        ?parseAsCEL       "yes"
        ?parseAsNumber    "no"
        ?units            nil
        ?callback         nil
        ?display          nil
        ?dontSave         nil
        ?editable         nil
        ?use              "cdfgData->wcount->value>1"
        ?description      nil
    )

    cdfCreateParam( cdfId
        ?name             "rcenter"
        ?prompt           "Resonator Center Wavelength [m]"
        ?type             "string"
        ?defValue         "1550e-9"
        ?storeDefault     "yes"
        ?parseAsCEL       "yes"
        ?parseAsNumber    "no"
        ?units            nil
        ?callback         nil
        ?display          nil
        ?dontSave         nil
        ?editable         nil
        ?use              nil
        ?description      nil
    )
    cdfCreateParam( cdfId
        ?name             "rfsr"
        ?prompt           "Resonator Free Spectral Range [Hz]"
        ?type             "string"
        ?defValue         "100G"
        ?storeDefault     "yes"
        ?parseAsCEL       "yes"
        ?parseAsNumber    "no"
        ?units            nil
        ?callback         nil
        ?display          nil
        ?dontSave         nil
        ?editable         nil
        ?use              nil
        ?description      nil
    )
    cdfCreateParam( cdfId
        ?name             "rmode"
        ?prompt           "Resonator Mode"
        ?type             "cyclic"
        ?choices          '("Linear" "Sinusoidal" "Exponential" "Inverse" "Lorentzian" "Ring")
        ?defValue         "Exponential"
        ?storeDefault     "yes"
        ?callback         nil
        ?display          nil
        ?dontSave         nil
        ?editable         nil
        ?use              nil
        ?description      nil
    )
    cdfCreateParam( cdfId
        ?name             "rcoef"
        ?prompt           "Extinction Coefficient"
        ?type             "string"
        ?defValue         "1"
        ?storeDefault     "yes"
        ?parseAsCEL       "yes"
        ?parseAsNumber    "no"
        ?units            nil
        ?callback         nil
        ?display          nil
        ?dontSave         nil
        ?editable         nil
        ?use              "cdfgData->rmode->value!=\"Linear\" && cdfgData->rmode->value!=\"Sinusoidal\""
        ?description      nil
    )
    cdfCreateParam( cdfId
        ?name             "rband"
        ?prompt           "Resonator Bandwidth"
        ?type             "string"
        ?defValue         "10G"
        ?storeDefault     "yes"
        ?parseAsCEL       "yes"
        ?parseAsNumber    "no"
        ?units            nil
        ?callback         nil
        ?display          nil
        ?dontSave         nil
        ?editable         nil
        ?use              "cdfgData->rmode->value==\"Lorentzian\""
        ?description      nil
    )

    cdfCreateParam( cdfId
        ?name             "control"
        ?prompt           "Voltage Control"
        ?type             "boolean"
        ?defValue         nil
        ?storeDefault     "yes"
        ?callback         nil
        ?display          nil
        ?dontSave         nil
        ?editable         nil
        ?use              nil
        ?description      nil
    )
    cdfCreateParam( cdfId
        ?name             "vhalf"
        ?prompt           "Half-Period [V]"
        ?type             "string"
        ?defValue         "1"
        ?storeDefault     "yes"
        ?parseAsCEL       "yes"
        ?parseAsNumber    "no"
        ?units            nil
        ?callback         nil
        ?display          nil
        ?dontSave         nil
        ?editable         nil
        ?use              "cdfgData->control->value"
        ?description      nil
    )
    cdfCreateParam( cdfId
        ?name             "phase0"
        ?prompt           "Start Phase [deg]"
        ?type             "string"
        ?defValue         "0"
        ?storeDefault     "yes"
        ?parseAsCEL       "yes"
        ?parseAsNumber    "no"
        ?units            nil
        ?callback         nil
        ?display          nil
        ?dontSave         nil
        ?editable         nil
        ?use              nil
        ?description      nil
    )


    ; ==================================================
    ; "Simulation Information" tab
    ; --------------------------------------------------

    cdfId->simInfo = list( nil )
    cdfId->simInfo->ams = '( nil
        isPrimitive       nil
        extraTerminals    nil
        propMapping       nil
        termMapping       nil
        termOrder         nil
        componentName     nil
        excludeParameters nil
        arrayParameters   nil
        stringParameters  nil
        referenceParameters nil
        enumParameters    nil
        instParameters    nil
        otherParameters   nil
        netlistProcedure  nil
    )
    cdfId->simInfo->auCdl = '( nil
        netlistProcOpts   nil
        dollarEqualParams nil
        dollarParams      nil
        modelName         ""
        namePrefix        ""
        propMapping       nil
        termOrder         nil
        componentName     nil
        instParameters    nil
        otherParameters   nil
        netlistProcedure  nil
    )
    cdfId->simInfo->auLvs = '( nil
        namePrefix        ""
        permuteRule       ""
        propMapping       nil
        deviceTerminals   ""
        termOrder         nil
        componentName     nil
        instParameters    nil
        otherParameters   nil
        netlistProcedure  nil
    )
    cdfId->simInfo->hspiceD = '( nil
        opParamExprList   nil
        optParamExprList  nil
        propMapping       nil
        termMapping       nil
        termOrder         nil
        namePrefix        ""
        componentName     nil
        instParameters    nil
        otherParameters   nil
        netlistProcedure  nil
    )
    cdfId->simInfo->spectre = '( nil
        modelParamExprList nil
        optParamExprList  nil
        opParamExprList   nil
        stringParameters  (rmode)
        propMapping       nil
        termMapping       nil
        termOrder         nil
        componentName     nil
        instParameters    (wcount wcenter fsr rcenter rfsr rcoef rband control vhalf phase0)
        otherParameters   nil
        netlistProcedure  HPHnetlistResonator
    )


    ; ==================================================
    ; "Interpreted Labels" tab
    ; --------------------------------------------------

    cdfId->instNameType            = "schematic"
    cdfId->instDisplayMode         = "instName"
    cdfId->termDisplayMode         = "none"
    cdfId->paramEvaluate           = "nil t t t nil"
    cdfId->paramDisplayMode        = "parameter"
    cdfId->paramLabelSet           = "wcount wcenter fsr"


    ; ==================================================
    ; "Other Settings" tab
    ; --------------------------------------------------

    cdfId->formInitProc            = ""
    cdfId->doneProc                = ""
    cdfId->buttonFieldWidth        = 340
    cdfId->fieldHeight             = 35
    cdfId->fieldWidth              = 360
    cdfId->promptWidth             = 175


    cdfSaveCDF( cdfId )
)
