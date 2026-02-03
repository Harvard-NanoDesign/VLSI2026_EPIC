/* ********************************************************************************
Organization     : Nano-Design Group, Harvard University
Address          : 150 Western Avenue, Allston, MA 02140, USA

File             : bend_euler.il
Version          : 1.0.0, Wed Mar 26 2025
Description      : CDF creation file for euler bend

Technology       : HPH (Harvard Photonics)
Library          : WDM (Wavelength-Domain Multiplexing)

Created by       : John Davis, johndavis@g.harvard.edu
Last Modified by : John Davis, johndavis@g.harvard.edu

Changelog
    - v1.0.0: Initial release
******************************************************************************* */


let( ( libId cellId cdfId )
    unless( cellId = ddGetObj( "wdm" "bend_euler" )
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
        ?display          "HPHcheckViewType(\"schematic\")"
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
        ?display          "HPHcheckViewType(\"schematic\")"
        ?dontSave         nil
        ?editable         nil
        ?use              "cdfgData->wcount->value>1"
        ?description      nil
    )


    cdfCreateParam( cdfId
        ?name             "ncenter"
        ?prompt           "Refractive Index"
        ?type             "string"
        ?defValue         "2.11"
        ?storeDefault     "yes"
        ?parseAsCEL       "yes"
        ?parseAsNumber    "no"
        ?units            nil
        ?callback         nil
        ?display          "HPHcheckViewType(\"schematic\")"
        ?dontSave         nil
        ?editable         nil
        ?use              nil
        ?description      nil
    )
    cdfCreateParam( cdfId
        ?name             "nslope"
        ?prompt           "Refractive Index Slope [1/m]"
        ?type             "string"
        ?defValue         "-10e3"
        ?storeDefault     "yes"
        ?parseAsCEL       "yes"
        ?parseAsNumber    "no"
        ?units            nil
        ?callback         nil
        ?display          "HPHcheckViewType(\"schematic\")"
        ?dontSave         nil
        ?editable         nil
        ?use              "cdfgData->wcount->value>1"
        ?description      nil
    )
    cdfCreateParam( cdfId
        ?name             "ecenter"
        ?prompt           "Extinction Coefficient"
        ?type             "string"
        ?defValue         "-1e5"
        ?storeDefault     "yes"
        ?parseAsCEL       "yes"
        ?parseAsNumber    "no"
        ?units            nil
        ?callback         nil
        ?display          "HPHcheckViewType(\"schematic\")"
        ?dontSave         nil
        ?editable         nil
        ?use              nil
        ?description      nil
    )
    cdfCreateParam( cdfId
        ?name             "eslope"
        ?prompt           "Extinction Coefficient Slope [1/m]"
        ?type             "string"
        ?defValue         "0"
        ?storeDefault     "yes"
        ?parseAsCEL       "yes"
        ?parseAsNumber    "no"
        ?units            nil
        ?callback         nil
        ?display          "HPHcheckViewType(\"schematic\")"
        ?dontSave         nil
        ?editable         nil
        ?use              "cdfgData->wcount->value>1"
        ?description      nil
    )

    cdfCreateParam( cdfId
        ?name             "lmode"
        ?prompt           "Loss Mode"
        ?type             "cyclic"
        ?choices          '("None" "Manual" "Length" "Extinction")
        ?defValue         "Length"
        ?storeDefault     "yes"
        ?callback         nil
        ?display          "HPHcheckViewType(\"schematic\")"
        ?dontSave         nil
        ?editable         nil
        ?use              nil
        ?description      nil
    )
    cdfCreateParam( cdfId
        ?name             "loss"
        ?prompt           "Loss [dB]"
        ?type             "string"
        ?defValue         "0"
        ?storeDefault     "yes"
        ?parseAsCEL       "yes"
        ?parseAsNumber    "no"
        ?units            nil
        ?callback         nil
        ?display          "HPHcheckViewType(\"schematic\")"
        ?dontSave         nil
        ?editable         nil
        ?use              "cdfgData->lmode->value==\"Manual\""
        ?description      nil
    )
    cdfCreateParam( cdfId
        ?name             "lcoef"
        ?prompt           "Loss [dB/cm]"
        ?type             "string"
        ?defValue         "0.2"
        ?storeDefault     "yes"
        ?parseAsCEL       "yes"
        ?parseAsNumber    "no"
        ?units            nil
        ?callback         nil
        ?display          "HPHcheckViewType(\"schematic\")"
        ?dontSave         nil
        ?editable         nil
        ?use              "cdfgData->lmode->value==\"Length\""
        ?description      nil
    )

    cdfCreateParam( cdfId
        ?name             "pmode"
        ?prompt           "Phase Mode"
        ?type             "cyclic"
        ?choices          '("None" "Manual" "Physics")
        ?defValue         "Physics"
        ?storeDefault     "yes"
        ?callback         nil
        ?display          "HPHcheckViewType(\"schematic\")"
        ?dontSave         nil
        ?editable         nil
        ?use              nil
        ?description      nil
    )
    cdfCreateParam( cdfId
        ?name             "phase"
        ?prompt           "Phase [degrees]"
        ?type             "string"
        ?defValue         "0"
        ?storeDefault     "yes"
        ?parseAsCEL       "yes"
        ?parseAsNumber    "no"
        ?units            nil
        ?callback         nil
        ?display          "HPHcheckViewType(\"schematic\")"
        ?dontSave         nil
        ?editable         nil
        ?use              "cdfgData->pmode->value==\"Manual\""
        ?description      nil
    )

    cdfCreateParam( cdfId
        ?name             "dmode"
        ?prompt           "Delay Mode"
        ?type             "cyclic"
        ?choices          '("None" "Manual" "Physics")
        ?defValue         "Physics"
        ?storeDefault     "yes"
        ?callback         nil
        ?display          "HPHcheckViewType(\"schematic\")"
        ?dontSave         nil
        ?editable         nil
        ?use              nil
        ?description      nil
    )
    cdfCreateParam( cdfId
        ?name             "dtime"
        ?prompt           "Delay [s]"
        ?type             "string"
        ?defValue         "1e-12"
        ?storeDefault     "yes"
        ?parseAsCEL       "yes"
        ?parseAsNumber    "no"
        ?units            nil
        ?callback         nil
        ?display          "HPHcheckViewType(\"schematic\")"
        ?dontSave         nil
        ?editable         nil
        ?use              "cdfgData->dmode->value==\"Manual\""
        ?description      nil
    )


    cdfCreateParam( cdfId
        ?name             "length"
        ?prompt           "Waveguide Length [m]"
        ?type             "string"
        ?defValue         "100e-6"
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
        ?name             "ww1"
        ?prompt           "Waveguide Width 1"
        ?type             "float"
        ?defValue         1e-6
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
        ?name             "ww2"
        ?prompt           "Waveguide Width 2"
        ?type             "float"
        ?defValue         1e-6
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
        ?name             "r"
        ?prompt           "Radius"
        ?type             "float"
        ?defValue         100e-6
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
        ?name             "theta"
        ?prompt           "Theta (deg)"
        ?type             "float"
        ?defValue         90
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
        ?name             "npoints"
        ?prompt           "Number of Points (deg)"
        ?type             "int"
        ?defValue         64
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
        ?name             "rotation"
        ?prompt           "Rotation (deg)"
        ?type             "float"
        ?defValue         0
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
        ?name             "imode"
        ?prompt           "Interpolation Mode"
        ?type             "string"
        ?defValue         "sine"
        ?storeDefault     "yes"
        ?callback         nil
        ?choices          nil
        ?display          nil
        ?dontSave         nil
        ?editable         nil
        ?use              nil
        ?description      nil
    )

    ;cdfCreateParam( cdfId
    ;    ?name             "layer"
    ;    ?prompt           "Layer"
    ;    ?type             "string"
    ;    ?defValue         "ln_wg1"
    ;    ?storeDefault     "yes"
    ;    ?callback         nil
    ;    ?choices          nil
    ;    ?display          nil
    ;    ?dontSave         nil
    ;    ?editable         nil
    ;    ?use              nil
    ;    ?description      nil
    ;)

    ;cdfCreateParam( cdfId
    ;    ?name             "purpose"
    ;    ?prompt           "Purpose"
    ;    ?type             "string"
    ;    ?defValue         "drawing"
    ;    ?storeDefault     "yes"
    ;    ?callback         nil
    ;    ?choices          nil
    ;    ?display          nil
    ;    ?dontSave         nil
    ;    ?editable         nil
    ;    ?use              nil
    ;    ?description      nil
    ;)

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
        namePrefix        "X"
        propMapping       (nil R r)
        termOrder         ("Lin<0>" "Lout<0>")
        componentName     nil
        instParameters    (R)
        otherParameters   nil
        netlistProcedure  ansCdlSubcktCall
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
        stringParameters  (pmode lmode dmode)
        propMapping       nil
        termMapping       nil
        termOrder         nil
        componentName     nil
        instParameters    (wcount wcenter fsr ncenter nslope ecenter eslope phase loss lcoef dtime length)
        otherParameters   nil
        netlistProcedure  WDMnetlistBend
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
