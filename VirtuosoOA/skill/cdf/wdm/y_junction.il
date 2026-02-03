/* ********************************************************************************
Organization     : Nano-Design Group, Harvard University
Address          : 150 Western Avenue, Allston, MA 02140, USA

File             : y_junction.il
Version          : 0.1.0, Wed Mar 26 2025
Description      : CDF creation file for y_junction

Technology       : HPH (Harvard Photonics)
Library          : WDM (Wavelength-Domain Multiplexing)

Created by       : Georgios Kyriazidis, gkyriazidis@g.haravard.edu
Last Modified by : Georgios Kyriazidis, gkyriazidis@g.haravard.edu

Changelog
    - v0.1.0: Initial release
******************************************************************************* */


let( ( libId cellId cdfId )
    unless( cellId = ddGetObj( "wdm" "y_junction" )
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
        ?name             "operation"
        ?prompt           "Functionality of Junction"
        ?type             "cyclic"
        ?defValue         "Splitter"
        ?choices          '("Splitter" "Combiner")
        ?storeDefault     "yes"
        ?callback         "WDMcallbackYJunction()"
        ?display          nil
        ?dontSave         nil
        ?editable         nil
        ?use              nil
        ?description      nil
    )


    cdfCreateParam( cdfId
        ?name             "wcount"
        ?prompt           "Number of Wavelengths"
        ?type             "int"
        ?defValue         1
        ?storeDefault     "yes"
        ?callback         nil
        ?display          "HPHcheckViewType(\"schematic\")"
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
        ?prompt           "Intrinsic Loss [dB]"
        ?type             "string"
        ?defValue         "2"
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
        ?name             "branches"
        ?prompt           "Branches"
        ?type             "int"
        ?defValue         2
        ?storeDefault     "yes"
        ?callback         "WDMcallbackYJunction()"
        ?display          nil
        ?dontSave         nil
        ?editable         nil
        ?use              nil
        ?description      nil
    )


    cdfCreateParam( cdfId
        ?name             "length"
        ?prompt           "Waveguide Length [m]"
        ?type             "float"
        ?defValue         0
        ?callback         nil
        ?display          nil
        ?dontSave         nil
        ?editable         "nil"
        ?use              nil
        ?description      nil
    )
    cdfCreateParam( cdfId
        ?name             "ww"
        ?prompt           "Waveguide Width [m]"
        ?type             "float"
        ?defValue         1e-6
        ?callback         nil
        ?display          "HPHcheckViewType(\"maskLayout\")"
        ?dontSave         nil
        ?editable         nil
        ?use              nil
        ?description      nil
    )
    cdfCreateParam( cdfId
        ?name             "gwg"
        ?prompt           "Gap of Waveguides [m]"
        ?type             "float"
        ?defValue         100e-6
        ?callback         "WDMcallbackYJunction()"
        ?display          nil
        ?dontSave         nil
        ?editable         nil
        ?use              nil
        ?description      nil
    )
    cdfCreateParam( cdfId
        ?name             "ltaper"
        ?prompt           "Length of Taper [m]"
        ?type             "string"
        ?defValue         "100e-6"
        ?storeDefault     "yes"
        ?parseAsCEL       "yes"
        ?parseAsNumber    "no"
        ?units            nil
        ?callback         "WDMcallbackYJunction()"
        ?display          nil
        ?dontSave         nil
        ?editable         nil
        ?use              nil
        ?description      nil
    )
    cdfCreateParam( cdfId
        ?name             "lsep"
        ?prompt           "Length of Seperator [m]"
        ?type             "string"
        ?defValue         "100e-6"
        ?storeDefault     "yes"
        ?parseAsCEL       "yes"
        ?parseAsNumber    "no"
        ?units            nil
        ?callback         "WDMcallbackYJunction()"
        ?display          "HPHcheckViewType(\"maskLayout\")"
        ?dontSave         nil
        ?editable         nil
        ?use              nil
        ?description      nil
    )


    cdfCreateParam( cdfId
        ?name             "num_points_core"
        ?prompt           "Number of Points"
        ?type             "int"
        ?defValue         100
        ?storeDefault     "yes"
        ?callback         nil
        ?display          nil
        ?dontSave         nil
        ?editable         nil
        ?use              nil
        ?description      nil
    )


    cdfCreateParam( cdfId
        ?name             "ports_in"
        ?prompt           "ports_in"
        ?type             "int"
        ?defValue         1
        ?storeDefault     "yes"
        ?callback         nil
        ?display          "nil"
        ?dontSave         nil
        ?editable         "nil"
        ?use              nil
        ?description      nil
    )
    cdfCreateParam( cdfId
        ?name             "ports_out"
        ?prompt           "ports_out"
        ?type             "int"
        ?defValue         1
        ?storeDefault     "yes"
        ?callback         nil
        ?display          "nil"
        ?dontSave         nil
        ?editable         "nil"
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
        stringParameters  (pmode lmode dmode )
        propMapping       nil
        termMapping       nil
        termOrder         nil
        componentName     nil
        instParameters    (operation wcount wcenter fsr ncenter nslope ecenter eslope phase loss lcoef dtime branches length ports_in ports_out)
        otherParameters   nil
        netlistProcedure  WDMnetlistYJunction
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

    cdfId->formInitProc            = "WDMcallbackYJunction"
    cdfId->doneProc                = ""
    cdfId->buttonFieldWidth        = 340
    cdfId->fieldHeight             = 35
    cdfId->fieldWidth              = 360
    cdfId->promptWidth             = 175


    cdfSaveCDF( cdfId )
)
