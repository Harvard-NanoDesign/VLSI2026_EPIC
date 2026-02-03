/* ********************************************************************************
Organization     : Nano-Design Group, Harvard University
Address          : 150 Western Avenue, Allston, MA 02140, USA

File             : mrr.il
Version          : 0.1.0, Wed Mar 26 2025
Description      : CDF creation file for mrr

Technology       : HPH (Harvard Photonics)
Library          : WDM (Wavelength-Domain Multiplexing)

Created by       : Georgios Kyriazidis, gkyriazidis@g.haravard.edu
Last Modified by : Georgios Kyriazidis, gkyriazidis@g.haravard.edu

Changelog
    - v0.1.0: Initial release
******************************************************************************* */


let( ( libId cellId cdfId )
    unless( cellId = ddGetObj( "wdm" "mrr" )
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
        ?prompt           "Functionality of MRR"
        ?type             "cyclic"
        ?defValue         "DoubleCoupled"
        ?choices          '("SingleCoupled" "DoubleCoupled")
        ?storeDefault     "yes"
        ?callback         nil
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
        ?callback         "WDMcallbackMRR()"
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
        ?callback         "WDMcallbackMRR()"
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
        ?callback         "WDMcallbackMRR()"
        ?display          "HPHcheckViewType(\"schematic\")"
        ?dontSave         nil
        ?editable         nil
        ?use              nil
        ?description      nil
    )
    cdfCreateParam( cdfId
        ?name             "loss"
        ?prompt           "Prop. Loss around Ring (Power) [dB]"
        ?type             "string"
        ?defValue         "3"
        ?storeDefault     "yes"
        ?parseAsCEL       "yes"
        ?parseAsNumber    "no"
        ?units            nil
        ?callback         "WDMcallbackMRR()"
        ?display          "HPHcheckViewType(\"schematic\")"
        ?dontSave         nil
        ?editable         nil
        ?use              "cdfgData->lmode->value==\"Manual\""
        ?description      nil
    )
    cdfCreateParam( cdfId
        ?name             "lcoef"
        ?prompt           "Prop. Loss around Ring (Power) [dB/cm]"
        ?type             "string"
        ?defValue         "0.2"
        ?storeDefault     "yes"
        ?parseAsCEL       "yes"
        ?parseAsNumber    "no"
        ?units            nil
        ?callback         "WDMcallbackMRR()"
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
        ?editable         "nil"
        ?use              "nil"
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
        ?choices          '("None" "Physics")   ; NOTE: ot sure what "Manual" would mean in this case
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
        ?name             "tau"
        ?prompt           "Transmission Coefficient"
        ?type             "string"
        ?defValue         "0.1"
        ?storeDefault     "yes"
        ?parseAsCEL       "yes"
        ?parseAsNumber    "no"
        ?units            nil
        ?callback         "WDMcallbackMRR()"
        ?display          nil
        ?dontSave         nil
        ?editable         nil
        ?use              nil
        ?description      nil
    )
    cdfCreateParam( cdfId
        ?name             "gamma"
        ?prompt           "Coupling Coefficient"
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
        ?name             "length"
        ?prompt           "Waveguide Length [m]"
        ?type             "float"
        ?defValue         100e-6
        ?callback         nil
        ?display          nil
        ?dontSave         nil
        ?editable         "nil"
        ?use              nil
        ?description      nil
    )
    cdfCreateParam( cdfId
        ?name             "l100"
        ?prompt           "L100 (Length for 100G FSR)"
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
        ?name             "Tmax"
        ?prompt           "Maximum Transmission [dB]"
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
        ?name             "Tmin"
        ?prompt           "Minimum Transmission [dB]"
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
        ?name             "qmrr"
        ?prompt           "MRR Q"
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
        ?name             "finessemrr"
        ?prompt           "MRR Finesse"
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
        ?name             "fsrmrr"
        ?prompt           "MRR FSR [Hz]"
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
        ?name             "ww1"
        ?prompt           "Waveguide Width (Input) [m]"
        ?type             "string"
        ?defValue         "1e-6"
        ?storeDefault     "yes"
        ?parseAsCEL       "yes"
        ?parseAsNumber    "no"
        ?units            nil
        ?callback         nil
        ?display          "HPHcheckViewType(\"maskLayout\")"
        ?dontSave         nil
        ?editable         nil
        ?use              nil
        ?description      nil
    )
    cdfCreateParam( cdfId
        ?name             "ww2"
        ?prompt           "Waveguide Width (Add-Coupling) [m]"
        ?type             "string"
        ?defValue         "1e-6"
        ?storeDefault     "yes"
        ?parseAsCEL       "yes"
        ?parseAsNumber    "no"
        ?units            nil
        ?callback         nil
        ?display          "HPHcheckViewType(\"maskLayout\")"
        ?dontSave         nil
        ?editable         nil
        ?use              nil
        ?description      nil
    )
    cdfCreateParam( cdfId
        ?name             "ww3"
        ?prompt           "Waveguide Width (Straight) [m]"
        ?type             "string"
        ?defValue         "1e-6"
        ?storeDefault     "yes"
        ?parseAsCEL       "yes"
        ?parseAsNumber    "no"
        ?units            nil
        ?callback         nil
        ?display          "HPHcheckViewType(\"maskLayout\")"
        ?dontSave         nil
        ?editable         nil
        ?use              nil
        ?description      nil
    )
    cdfCreateParam( cdfId
        ?name             "ww4"
        ?prompt           "Waveguide Width (Drop-Coupling) [m]"
        ?type             "string"
        ?defValue         "1e-6"
        ?storeDefault     "yes"
        ?parseAsCEL       "yes"
        ?parseAsNumber    "no"
        ?units            nil
        ?callback         nil
        ?display          "HPHcheckViewType(\"maskLayout\")"
        ?dontSave         nil
        ?editable         nil
        ?use              nil
        ?description      nil
    )
    cdfCreateParam( cdfId
        ?name             "ww5"
        ?prompt           "Waveguide Width (Output) [m]"
        ?type             "string"
        ?defValue         "1e-6"
        ?storeDefault     "yes"
        ?parseAsCEL       "yes"
        ?parseAsNumber    "no"
        ?units            nil
        ?callback         nil
        ?display          "HPHcheckViewType(\"maskLayout\")"
        ?dontSave         nil
        ?editable         nil
        ?use              nil
        ?description      nil
    )

    cdfCreateParam( cdfId
        ?name             "r1"
        ?prompt           "Radius #1 [m]"
        ?type             "string"
        ?defValue         "100e-6"
        ?storeDefault     "yes"
        ?parseAsCEL       "yes"
        ?parseAsNumber    "no"
        ?units            nil
        ?callback         "WDMcallbackMRR()"
        ?display          "HPHcheckViewType(\"maskLayout\")"
        ?dontSave         nil
        ?editable         nil
        ?use              nil
        ?description      nil
    )
    cdfCreateParam( cdfId
        ?name             "r2"
        ?prompt           "Radius #2 [m]"
        ?type             "string"
        ?defValue         "100e-6"
        ?storeDefault     "yes"
        ?parseAsCEL       "yes"
        ?parseAsNumber    "no"
        ?units            nil
        ?callback         "WDMcallbackMRR()"
        ?display          "HPHcheckViewType(\"maskLayout\")"
        ?dontSave         nil
        ?editable         nil
        ?use              nil
        ?description      nil
    )
    cdfCreateParam( cdfId
        ?name             "r3"
        ?prompt           "Radius #3 [m]"
        ?type             "string"
        ?defValue         "100e-6"
        ?storeDefault     "yes"
        ?parseAsCEL       "yes"
        ?parseAsNumber    "no"
        ?units            nil
        ?callback         "WDMcallbackMRR()"
        ?display          "HPHcheckViewType(\"maskLayout\")"
        ?dontSave         nil
        ?editable         nil
        ?use              nil
        ?description      nil
    )
    cdfCreateParam( cdfId
        ?name             "r4"
        ?prompt           "Radius #4 [m]"
        ?type             "string"
        ?defValue         "100e-6"
        ?storeDefault     "yes"
        ?parseAsCEL       "yes"
        ?parseAsNumber    "no"
        ?units            nil
        ?callback         "WDMcallbackMRR()"
        ?display          "HPHcheckViewType(\"maskLayout\")"
        ?dontSave         nil
        ?editable         nil
        ?use              nil
        ?description      nil
    )

    cdfCreateParam( cdfId
        ?name             "lstraight"
        ?prompt           "Length of Straight Segments [m]"
        ?type             "string"
        ?defValue         "100e-6"
        ?storeDefault     "yes"
        ?parseAsCEL       "yes"
        ?parseAsNumber    "no"
        ?units            nil
        ?callback         "WDMcallbackMRR()"
        ?display          nil
        ?dontSave         nil
        ?editable         nil
        ?use              nil
        ?description      nil
    )

    cdfCreateParam( cdfId
        ?name             "gwg1"
        ?prompt           "Gap of Waveguides (Add) [m]"
        ?type             "float"
        ?defValue         1e-6
        ?callback         nil
        ?display          nil
        ?dontSave         nil
        ?editable         nil
        ?use              nil
        ?description      nil
    )
    cdfCreateParam( cdfId
        ?name             "gwg2"
        ?prompt           "Gap of Waveguides (Drop) [m]"
        ?type             "float"
        ?defValue         1e-6
        ?callback         nil
        ?display          nil
        ?dontSave         nil
        ?editable         nil
        ?use              nil
        ?description      nil
    )


    cdfCreateParam( cdfId
        ?name             "heater"
        ?prompt           "Heater Presence"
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
        ?name             "hmar"
        ?prompt           "Heater Margin [m]"
        ?type             "string"
        ?defValue         "10e-6"
        ?storeDefault     "yes"
        ?parseAsCEL       "yes"
        ?parseAsNumber    "no"
        ?units            nil
        ?callback         nil
        ?display          "HPHcheckViewType(\"maskLayout\")"
        ?dontSave         nil
        ?editable         nil
        ?use              "cdfgData->heater->value"
        ?description      nil
    )
    cdfCreateParam( cdfId
        ?name             "hexp"
        ?prompt           "Heater Expand [m]"
        ?type             "string"
        ?defValue         "0.5e-6"
        ?storeDefault     "yes"
        ?parseAsCEL       "yes"
        ?parseAsNumber    "no"
        ?units            nil
        ?callback         nil
        ?display          "HPHcheckViewType(\"maskLayout\")"
        ?dontSave         nil
        ?editable         nil
        ?use              "cdfgData->heater->value"
        ?description      nil
    )
    cdfCreateParam( cdfId
        ?name             "hres"
        ?prompt           "Heater Resistance [Ohm]"
        ?type             "string"
        ?defValue         "1k"
        ?storeDefault     "yes"
        ?parseAsCEL       "yes"
        ?parseAsNumber    "no"
        ?units            nil
        ?callback         nil
        ?display          "HPHcheckViewType(\"schematic\")"
        ?dontSave         nil
        ?editable         nil
        ?use              "cdfgData->heater->value"
        ?description      nil
    )
    cdfCreateParam( cdfId
        ?name             "hcoef"
        ?prompt           "Heater Coefficient [1/W]"
        ?type             "string"
        ?defValue         "5e-4"
        ?storeDefault     "yes"
        ?parseAsCEL       "yes"
        ?parseAsNumber    "no"
        ?units            nil
        ?callback         nil
        ?display          "HPHcheckViewType(\"schematic\")"
        ?dontSave         nil
        ?editable         nil
        ?use              "cdfgData->heater->value"
        ?description      nil
    )
    cdfCreateParam( cdfId
        ?name             "hfreq"
        ?prompt           "Heater Cut-off Frequency [Hz]"
        ?type             "string"
        ?defValue         "10k"
        ?storeDefault     "yes"
        ?parseAsCEL       "yes"
        ?parseAsNumber    "no"
        ?units            nil
        ?callback         nil
        ?display          "HPHcheckViewType(\"schematic\")"
        ?dontSave         nil
        ?editable         nil
        ?use              "cdfgData->heater->value"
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
        stringParameters  nil
        propMapping       nil
        termMapping       nil
        termOrder         nil
        componentName     nil
        instParameters    (operation wcount wcenter fsr ncenter nslope ecenter eslope pmode lmode loss lcoef dmode dtime length tau heater hres hcoef hfreq)
        otherParameters   nil
        netlistProcedure  WDMnetlistMRR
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

    cdfId->formInitProc            = "WDMcallbackMRR"
    cdfId->doneProc                = ""
    cdfId->buttonFieldWidth        = 340
    cdfId->fieldHeight             = 35
    cdfId->fieldWidth              = 360
    cdfId->promptWidth             = 175


    cdfSaveCDF( cdfId )
)
