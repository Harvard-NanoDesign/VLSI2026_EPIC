/* ********************************************************************************
Organization     : Nano-Design Group, Harvard University
Address          : 150 Western Avenue, Allston, MA 02140, USA

File             : mzi_multi.il
Version          : 0.1.0, Wed Mar 26 2025
Description      : CDF creation file for mzi_multi

Technology       : HPH (Harvard Photonics)
Library          : WDM (Wavelength-Domain Multiplexing)

Created by       : Georgios Kyriazidis, gkyriazidis@g.haravard.edu
Last Modified by : Georgios Kyriazidis, gkyriazidis@g.haravard.edu

Changelog
    - v0.1.0: Initial release
******************************************************************************* */


let( ( libId cellId cdfId )
    unless( cellId = ddGetObj( "wdm" "mzi_multi" )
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
        ?callback         "WDMcallbackMziMulti()"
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
        ?callback         "WDMcallbackMziMulti()"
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
        ?name             "vpi1"
        ?prompt           "Vpi1 (single branch PI phase shift)"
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
        ?name             "fsrpi1"
        ?prompt           "FSRpi1 (FSR for PI phase shift)"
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
        ?name             "dl100"
        ?prompt           "DL100 (for 100G FSR)"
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
        ?name             "branches"
        ?prompt           "Branches"
        ?type             "int"
        ?defValue         2
        ?storeDefault     "yes"
        ?callback         nil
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
        ?defValue         100e-6
        ?storeDefault     "no"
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
        ?name             "jtaper"
        ?prompt           "Junction Taper [m]"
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
        ?name             "jsep"
        ?prompt           "Junction Seperation [m]"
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
        ?name             "jloss"
        ?prompt           "Junction Intrinsic Loss [dB]"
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
        ?name             "lpre"
        ?prompt           "Length of Prefix [m]"
        ?type             "string"
        ?defValue         "0"
        ?storeDefault     "yes"
        ?parseAsCEL       "yes"
        ?parseAsNumber    "no"
        ?units            nil
        ?callback         "WDMcallbackMziMulti()"
        ?display          nil
        ?dontSave         nil
        ?editable         nil
        ?use              nil
        ?description      nil
    )
    cdfCreateParam( cdfId
        ?name             "lext"
        ?prompt           "Length of Extension [m]"
        ?type             "string"
        ?defValue         "0"
        ?storeDefault     "yes"
        ?parseAsCEL       "yes"
        ?parseAsNumber    "no"
        ?units            nil
        ?callback         "WDMcallbackMziMulti()"
        ?display          nil
        ?dontSave         nil
        ?editable         nil
        ?use              nil
        ?description      nil
    )

    cdfCreateParam( cdfId
        ?name             "we"
        ?prompt           "Electrode Width [m]"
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
        ?name             "gwe"
        ?prompt           "Gap of Electrodes [m]"
        ?type             "string"
        ?defValue         "3e-6"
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
        ?name             "wefd"
        ?prompt           "Width of E-field [m]"
        ?type             "string"
        ?defValue         "5e-6"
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
        ?name             "active"
        ?prompt           "Length of Active [m]"
        ?type             "string"
        ?defValue         "1e-3"
        ?storeDefault     "yes"
        ?parseAsCEL       "yes"
        ?parseAsNumber    "no"
        ?units            nil
        ?callback         "WDMcallbackMziMulti()"
        ?display          nil
        ?dontSave         nil
        ?editable         nil
        ?use              nil
        ?description      nil
    )
    cdfCreateParam( cdfId
        ?name             "segments"
        ?prompt           "Segments"
        ?type             "int"
        ?defValue         1
        ?storeDefault     "yes"
        ?callback         "WDMcallbackMziMulti()"
        ?display          nil
        ?dontSave         nil
        ?editable         nil
        ?use              nil
        ?description      nil
    )
    cdfCreateParam( cdfId
        ?name             "smode"
        ?prompt           "Segmentation Mode"
        ?type             "cyclic"
        ?choices          '("Uniform" "Binary-Weighted" "Custom")
        ?defValue         "Uniform"
        ?storeDefault     "yes"
        ?callback         "WDMcallbackMziMulti()"
        ?display          nil
        ?dontSave         nil
        ?editable         nil
        ?use              "cdfgData->segments->value>1"
        ?description      nil
    )
    cdfCreateParam( cdfId
        ?name             "slist"
        ?prompt           "Segmentation List"
        ?type             "string"
        ?defValue         "0.5,0.5"
        ?storeDefault     "yes"
        ?callback         "WDMcallbackMziMulti()"
        ?display          nil
        ?dontSave         nil
        ?editable         nil
        ?use              "cdfgData->smode->value==\"Custom\""
        ?description      nil
    )
    cdfCreateParam( cdfId
        ?name             "bits"
        ?prompt           "Bits"
        ?type             "int"
        ?defValue         1
        ?storeDefault     "yes"
        ?callback         "WDMcallbackMziMulti()"
        ?display          nil
        ?dontSave         nil
        ?editable         nil
        ?use              "(cdfgData->segments->value>1) && (cdfgData->smode->value==\"Binary-Weighted\")"
        ?description      nil
    )
    cdfCreateParam( cdfId
        ?name             "gls"
        ?prompt           "Gap of Segments [m]"
        ?type             "string"
        ?defValue         "100e-6"
        ?storeDefault     "yes"
        ?parseAsCEL       "yes"
        ?parseAsNumber    "no"
        ?units            nil
        ?callback         "WDMcallbackMziMulti()"
        ?display          nil
        ?dontSave         nil
        ?editable         nil
        ?use              "cdfgData->segments->value>1"
        ?description      nil
    )

    cdfCreateParam( cdfId
        ?name             "share"
        ?prompt           "Share Electrodes"
        ?type             "boolean"
        ?defValue         t
        ?storeDefault     "yes"
        ?callback         nil
        ?display          "nil"
        ?dontSave         nil
        ?editable         "nil"
        ?use              "cdfgData->branches->value>1"
        ?description      nil
    )
    cdfCreateParam( cdfId
        ?name             "connE"
        ?prompt           "Connect Electrodes"
        ?type             "boolean"
        ?defValue         nil
        ?storeDefault     "yes"
        ?callback         nil
        ?display          nil
        ?dontSave         nil
        ?editable         nil
        ?use              "cdfgData->share->value"
        ?description      nil
    )
    cdfCreateParam( cdfId
        ?name             "signals"
        ?prompt           "signals"
        ?type             "int"
        ?defValue         2
        ?storeDefault     "yes"
        ?callback         nil
        ?display          "nil"
        ?dontSave         nil
        ?editable         "nil"
        ?use              nil
        ?description      nil
    )
    cdfCreateParam( cdfId
        ?name             "escE"
        ?prompt           "Escape Electrodes"
        ?type             "boolean"
        ?defValue         nil
        ?storeDefault     "yes"
        ?callback         nil
        ?display          nil
        ?dontSave         nil
        ?editable         nil
        ?use              "cdfgData->connE->value"
        ?description      nil
    )
    cdfCreateParam( cdfId
        ?name             "wesc"
        ?prompt           "Width of Vertical Connect [m]"
        ?type             "string"
        ?defValue         "200e-6"
        ?storeDefault     "yes"
        ?parseAsCEL       "yes"
        ?parseAsNumber    "no"
        ?units            nil
        ?callback         nil
        ?display          nil
        ?dontSave         nil
        ?editable         nil
        ?use              "cdfgData->connE->value"
        ?description      nil
    )
    cdfCreateParam( cdfId
        ?name             "glc"
        ?prompt           "Gap of Vertical Connect [m]"
        ?type             "string"
        ?defValue         "25e-6"
        ?storeDefault     "yes"
        ?parseAsCEL       "yes"
        ?parseAsNumber    "no"
        ?units            nil
        ?callback         nil
        ?display          nil
        ?dontSave         nil
        ?editable         nil
        ?use              "cdfgData->connE->value"
        ?description      nil
    )
    cdfCreateParam( cdfId
        ?name             "gwc"
        ?prompt           "Gap of Horizontal Connect [m]"
        ?type             "string"
        ?defValue         "25e-6"
        ?storeDefault     "yes"
        ?parseAsCEL       "yes"
        ?parseAsNumber    "no"
        ?units            nil
        ?callback         nil
        ?display          nil
        ?dontSave         nil
        ?editable         nil
        ?use              "cdfgData->connE->value"
        ?description      nil
    )

    cdfCreateParam( cdfId
        ?name             "tuner"
        ?prompt           "Tuner Presence"
        ?type             "boolean"
        ?defValue         nil
        ?storeDefault     "yes"
        ?callback         "WDMcallbackMziMulti()"
        ?display          nil
        ?dontSave         nil
        ?editable         nil
        ?use              nil
        ?description      nil
    )
    cdfCreateParam( cdfId
        ?name             "tlen"
        ?prompt           "Length of Tuner"
        ?type             "string"
        ?defValue         "100e-6"
        ?storeDefault     "yes"
        ?parseAsCEL       "yes"
        ?parseAsNumber    "no"
        ?units            nil
        ?callback         "WDMcallbackMziMulti()"
        ?display          nil
        ?dontSave         nil
        ?editable         nil
        ?use              "cdfgData->tuner->value"
        ?description      nil
    )


    cdfCreateParam( cdfId
        ?name             "ecoef"
        ?prompt           "Electrical Coefficient [1/V]"
        ?type             "string"
        ?defValue         "5e-4"
        ?storeDefault     "yes"
        ?parseAsCEL       "yes"
        ?parseAsNumber    "no"
        ?units            nil
        ?callback         "WDMcallbackMziMulti()"
        ?display          "HPHcheckViewType(\"schematic\")"
        ?dontSave         nil
        ?editable         nil
        ?use              nil
        ?description      nil
    )
    cdfCreateParam( cdfId
        ?name             "efreq"
        ?prompt           "Electrical Cut-off Frequency [Hz]"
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
        ?use              nil
        ?description      nil
    )
    cdfCreateParam( cdfId
        ?name             "eres"
        ?prompt           "Unit Resistance [Ohm*m/m]"
        ?type             "string"
        ?defValue         "0.1"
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
        ?name             "echor"
        ?prompt           "Unit Horizontal Capacitance [F/m]"
        ?type             "string"
        ?defValue         "40e-12"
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
        ?name             "ecver"
        ?prompt           "Unit Vertical Capacitance [F/m2]"
        ?type             "string"
        ?defValue         "20e-6"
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
        ?name             "imbalancer"
        ?prompt           "Imbalancer Presence"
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
        ?name             "idelta"
        ?prompt           "Imbalancer Difference [m]"
        ?type             "string"
        ?defValue         "0"
        ?storeDefault     "yes"
        ?parseAsCEL       "yes"
        ?parseAsNumber    "no"
        ?units            nil
        ?callback         "WDMcallbackMziMulti()"
        ?display          nil
        ?dontSave         nil
        ?editable         nil
        ?use              "cdfgData->imbalancer->value"
        ?description      nil
    )
    cdfCreateParam( cdfId
        ?name             "iradius"
        ?prompt           "Imbalancer Radius [m]"
        ?type             "string"
        ?defValue         "100e-6"
        ?storeDefault     "yes"
        ?parseAsCEL       "yes"
        ?parseAsNumber    "no"
        ?units            nil
        ?callback         "WDMcallbackMziMulti()"
        ?display          nil
        ?dontSave         nil
        ?editable         nil
        ?use              "cdfgData->imbalancer->value"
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
        ?name             "hwidth"
        ?prompt           "Heater Width [m]"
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
        namePrefix        "X"
        propMapping       nill
        termOrder         ("Lin<0>" "Lout<0>")
        componentName     nil
        instParameters    nil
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
        stringParameters  (pmode lmode dmode smode slist)
        propMapping       nil
        termMapping       nil
        termOrder         nil
        componentName     nil
        instParameters    (wcount wcenter fsr ncenter nslope ecenter eslope phase loss lcoef dtime branches length we jloss active segments bits imbalancer idelta iradius connE signals escE wesc ecoef efreq eres echor ecver heater hres hcoef hfreq)
        otherParameters   nil
        netlistProcedure  WDMnetlistMziMulti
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

    cdfId->formInitProc            = "WDMcallbackMziMulti"
    cdfId->doneProc                = ""
    cdfId->buttonFieldWidth        = 340
    cdfId->fieldHeight             = 35
    cdfId->fieldWidth              = 360
    cdfId->promptWidth             = 175


    cdfSaveCDF( cdfId )
)
