/* ********************************************************************************
Organization     : Nano-Design Group, Harvard University
Address          : 150 Western Avenue, Allston, MA 02140, USA

File             : amplifier.il
Version          : 1.0.0, Wed Mar 26 2025
Description      : CDF creation file for amplifier

Technology       : HPH (Harvard Photonics)
Library          : HPH (Technology Library)

Created by       : Georgios Kyriazidis, gkyriazidis@g.haravard.edu
Last Modified by : Georgios Kyriazidis, gkyriazidis@g.haravard.edu

Changelog
    - v1.0.0: Initial release
******************************************************************************* */


let( ( libId cellId cdfId )
    unless( cellId = ddGetObj( "hph" "amplifier" )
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
        ?choices          nil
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
        ?name             "gain"
        ?prompt           "Linear Gain"
        ?type             "string"
        ?defValue         "1"
        ?storeDefault     "yes"
        ?parseAsCEL       "yes"
        ?parseAsNumber    "no"
        ?units            nil
        ?callback         nil
        ?choices          nil
        ?display          nil
        ?dontSave         nil
        ?editable         nil
        ?use              nil
        ?description      nil
    )
    cdfCreateParam( cdfId
        ?name             "saturation"
        ?prompt           "Saturation"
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
        ?name             "spower"
        ?prompt           "Saturation Power"
        ?type             "string"
        ?defValue         "1"
        ?storeDefault     "yes"
        ?parseAsCEL       "yes"
        ?parseAsNumber    "no"
        ?units            nil
        ?callback         nil
        ?choices          nil
        ?display          nil
        ?dontSave         nil
        ?editable         nil
        ?use              "cdfgData->saturation->value"
        ?description      nil
    )


    cdfCreateParam( cdfId
        ?name             "noise"
        ?prompt           "Noise"
        ?type             "cyclic"
        ?choices          '("None" "Random" "Normal")
        ?defValue         "None"
        ?storeDefault     "yes"
        ?callback         nil
        ?display          nil
        ?dontSave         nil
        ?editable         nil
        ?use              nil
        ?description      nil
    )
    cdfCreateParam( cdfId
        ?name             "nampl"
        ?prompt           "Noise Amplitude [V]"
        ?type             "string"
        ?defValue         "1e-6"
        ?storeDefault     "yes"
        ?parseAsCEL       "yes"
        ?parseAsNumber    "no"
        ?units            nil
        ?callback         nil
        ?choices          nil
        ?display          nil
        ?dontSave         nil
        ?editable         nil
        ?use              "cdfgData->noise->value!=\"None\""
        ?description      nil
    )
    cdfCreateParam( cdfId
        ?name             "ndev"
        ?prompt           "Noise Normalized Deviation"
        ?type             "string"
        ?defValue         "1e-2"
        ?storeDefault     "yes"
        ?parseAsCEL       "yes"
        ?parseAsNumber    "no"
        ?units            nil
        ?callback         nil
        ?choices          nil
        ?display          nil
        ?dontSave         nil
        ?editable         nil
        ?use              "cdfgData->noise->value!=\"None\""
        ?description      nil
    )


    cdfCreateParam( cdfId
        ?name             "broadening"
        ?prompt           "Broadening"
        ?type             "boolean"
        ?defValue         nil
        ?storeDefault     "no"
        ?callback         nil
        ?display          nil
        ?dontSave         nil
        ?editable         nil
        ?use              nil
        ?description      nil
    )
    cdfCreateParam( cdfId
        ?name             "spread"
        ?prompt           "Spread [Hz]"
        ?type             "string"
        ?defValue         "500G"
        ?storeDefault     "yes"
        ?parseAsCEL       "yes"
        ?parseAsNumber    "no"
        ?units            nil
        ?callback         nil
        ?display          nil
        ?dontSave         nil
        ?editable         nil
        ?use              "cdfgData->wcount->value>1 && cdfgData->broadening->value"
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
        stringParameters  (noise)
        propMapping       nil
        termMapping       nil
        termOrder         nil
        componentName     nil
        instParameters    (wcount gain saturation spower nampl)
        otherParameters   nil
        netlistProcedure  HPHnetlistAmplifier
    )


    ; ==================================================
    ; "Interpreted Labels" tab
    ; --------------------------------------------------

    cdfId->instNameType            = "schematic"
    cdfId->instDisplayMode         = "instName"
    cdfId->termDisplayMode         = "none"
    cdfId->paramEvaluate           = "nil t t t nil"
    cdfId->paramDisplayMode        = "parameter"
    cdfId->paramLabelSet           = "wcount gain"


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
