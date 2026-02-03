/* ********************************************************************************
Organization     : Nano-Design Group, Harvard University
Address          : 150 Western Avenue, Allston, MA 02140, USA

File             : eo_multi.il
Version          : 0.1.0, Tue Sep 23 2025
Description      : CDF creation file for hln.eo_multi

Technology       : HPH (Harvard Photonics)
Library          : HLN (Harvard Lithium Niobate)

Created by       : Georgios Kyriazidis, gkyriazidis@g.harvard.edu
Last Modified by : Georgios Kyriazidis, gkyriazidis@g.harvard.edu

Changelog
    - v0.1.0: Initial release
******************************************************************************* */


let( ( libId cellId cdfId )
    unless( cellId = ddGetObj( "hln" "eo_multi" )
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
        ?defValue         "1.911"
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
        ?defValue         "1e-6"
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
        ?callback         nil
        ?display          "HPHcheckViewType(\"schematic\")"
        ?dontSave         nil
        ?editable         nil
        ?use              "cdfgData->dmode->value==\"Manual\""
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
        ?callback         nil
        ?display          "HPHcheckViewType(\"schematic\")"
        ?dontSave         nil
        ?editable         nil
        ?use              "cdfgData->lmode->value==\"Length\""
        ?description      nil
    )


    cdfCreateParam( cdfId
        ?name             "tmode"
        ?prompt           "Temperature Mode"
        ?type             "cyclic"
        ?choices          '("None" "Uniform" "Differential" "Distribution")
        ?defValue         "None"
        ?storeDefault     "yes"
        ?callback         nil
        ?display          "HPHcheckViewType(\"schematic\")"
        ?dontSave         nil
        ?editable         nil
        ?use              nil
        ?description      nil
    )
    cdfCreateParam( cdfId
        ?name             "toffset"
        ?prompt           "Temperature Offset [K]"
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
        ?use              "cdfgData->tmode->value!=\"None\""
        ?description      nil
    )
    cdfCreateParam( cdfId
        ?name             "tstep"
        ?prompt           "Temperature Step [K]"
        ?type             "string"
        ?defValue         "5"
        ?storeDefault     "yes"
        ?parseAsCEL       "yes"
        ?parseAsNumber    "no"
        ?units            nil
        ?callback         nil
        ?display          "HPHcheckViewType(\"schematic\")"
        ?dontSave         nil
        ?editable         nil
        ?use              "cdfgData->tmode->value==\"Differential\""
        ?description      nil
    )
    cdfCreateParam( cdfId
        ?name             "tlist"
        ?prompt           "Temperature Divergence [K]"
        ?type             "string"
        ?defValue         "0"
        ?storeDefault     "yes"
        ?callback         nil
        ?display          "HPHcheckViewType(\"schematic\")"
        ?dontSave         nil
        ?editable         nil
        ?use              "cdfgData->tmode->value==\"Distribution\""
        ?description      nil
    )
    cdfCreateParam( cdfId
        ?name             "tslope"
        ?prompt           "Temperature Slope [1/K]"
        ?type             "string"
        ?defValue         "1e-5"
        ?storeDefault     "yes"
        ?parseAsCEL       "yes"
        ?parseAsNumber    "no"
        ?units            nil
        ?callback         nil
        ?display          "HPHcheckViewType(\"schematic\")"
        ?dontSave         nil
        ?editable         nil
        ?use              "cdfgData->tmode->value!=\"None\""
        ?description      nil
    )


    cdfCreateParam( cdfId
        ?name             "branches"
        ?prompt           "Branches"
        ?type             "int"
        ?defValue         2
        ?storeDefault     "yes"
        ?callback         "HLNcallbackEoMulti()"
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
        ?callback         nil
        ?display          "HPHcheckViewType(\"maskLayout\")"
        ?dontSave         nil
        ?editable         nil
        ?use              nil
        ?description      nil
    )
    cdfCreateParam( cdfId
        ?name             "gww"
        ?prompt           "Branches Gap [m]"
        ?type             "string"
        ?defValue         "100e-6"
        ?storeDefault     "yes"
        ?parseAsCEL       "yes"
        ?parseAsNumber    "no"
        ?callback         nil
        ?display          nil
        ?dontSave         nil
        ?editable         nil
        ?use              "cdfgData->branches->value>1"
        ?description      nil
    )
    cdfCreateParam( cdfId
        ?name             "lpre"
        ?prompt           "Prefix Length [m]"
        ?type             "string"
        ?defValue         "0"
        ?storeDefault     "yes"
        ?parseAsCEL       "yes"
        ?parseAsNumber    "no"
        ?callback         "HLNcallbackEoMulti()"
        ?display          nil
        ?dontSave         nil
        ?editable         nil
        ?use              nil
        ?description      nil
    )
    cdfCreateParam( cdfId
        ?name             "lext"
        ?prompt           "Extension Length [m]"
        ?type             "string"
        ?defValue         "0"
        ?storeDefault     "yes"
        ?parseAsCEL       "yes"
        ?parseAsNumber    "no"
        ?callback         "HLNcallbackEoMulti()"
        ?display          nil
        ?dontSave         nil
        ?editable         nil
        ?use              nil
        ?description      nil
    )


    cdfCreateParam( cdfId
        ?name             "signals"
        ?prompt           "signals"
        ?type             "int"
        ?defValue         3
        ?storeDefault     "yes"
        ?callback         nil
        ?display          "nil"
        ?dontSave         nil
        ?editable         "nil"
        ?use              nil
        ?description      nil
    )
    cdfCreateParam( cdfId
        ?name             "active"
        ?prompt           "Active Length [m]"
        ?type             "string"
        ?defValue         "1e-3"
        ?storeDefault     "yes"
        ?parseAsCEL       "yes"
        ?parseAsNumber    "no"
        ?callback         "HLNcallbackEoMulti()"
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
        ?defValue         "10e-6"
        ?storeDefault     "yes"
        ?parseAsCEL       "yes"
        ?parseAsNumber    "no"
        ?callback         nil
        ?display          nil
        ?dontSave         nil
        ?editable         nil
        ?use              nil
        ?description      nil
    )
    cdfCreateParam( cdfId
        ?name             "gee"
        ?prompt           "Electrodes Gap [m]"
        ?type             "string"
        ?defValue         "3e-6"
        ?storeDefault     "yes"
        ?parseAsCEL       "yes"
        ?parseAsNumber    "no"
        ?callback         nil
        ?display          nil
        ?dontSave         nil
        ?editable         nil
        ?use              nil
        ?description      nil
    )
    cdfCreateParam( cdfId
        ?name             "wefd"
        ?prompt           "E-field Width [m]"
        ?type             "string"
        ?defValue         "5e-6"
        ?storeDefault     "yes"
        ?parseAsCEL       "yes"
        ?parseAsNumber    "no"
        ?callback         nil
        ?display          "HPHcheckViewType(\"maskLayout\")"
        ?dontSave         nil
        ?editable         nil
        ?use              nil
        ?description      nil
    )


    cdfCreateParam( cdfId
        ?name             "share"
        ?prompt           "Share Electrodes"
        ?type             "boolean"
        ?defValue         t
        ?storeDefault     "yes"
        ?callback         "HLNcallbackEoMulti()"
        ?display          nil
        ?dontSave         nil
        ?editable         nil
        ?use              "cdfgData->branches->value>1"
        ?description      nil
    )
    cdfCreateParam( cdfId
        ?name             "connE"
        ?prompt           "Connect Electrodes"
        ?type             "boolean"
        ?defValue         nil
        ?storeDefault     "yes"
        ?callback         "HLNcallbackEoMulti()"
        ?display          nil
        ?dontSave         nil
        ?editable         nil
        ?use              "cdfgData->branches->value>1 && cdfgData->emode->value!=\"Traveling\" && cdfgData->share->value"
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
        ?prompt           "Connect Width [m]"
        ?type             "string"
        ?defValue         "20e-6"
        ?storeDefault     "yes"
        ?parseAsCEL       "yes"
        ?parseAsNumber    "no"
        ?callback         nil
        ?display          nil
        ?dontSave         nil
        ?editable         nil
        ?use              "cdfgData->connE->value"
        ?description      nil
    )
    cdfCreateParam( cdfId
        ?name             "gce"
        ?prompt           "Connect Gap [m]"
        ?type             "string"
        ?defValue         "25e-6"
        ?storeDefault     "yes"
        ?parseAsCEL       "yes"
        ?parseAsNumber    "no"
        ?callback         nil
        ?display          nil
        ?dontSave         nil
        ?editable         nil
        ?use              "cdfgData->connE->value"
        ?description      nil
    )


    cdfCreateParam( cdfId
        ?name             "segments"
        ?prompt           "Segments"
        ?type             "int"
        ?defValue         1
        ?storeDefault     "yes"
        ?callback         "HLNcallbackEoMulti()"
        ?display          nil
        ?dontSave         nil
        ?editable         nil
        ?use              "cdfgData->emode->value!=\"Traveling\""
        ?description      nil
    )
    cdfCreateParam( cdfId
        ?name             "smode"
        ?prompt           "Segmentation Mode"
        ?type             "cyclic"
        ?choices          '("Uniform" "Binary-Weighted" "Inverse-Sine" "Custom")
        ?defValue         "Uniform"
        ?storeDefault     "yes"
        ?callback         "HLNcallbackEoMulti()"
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
        ?callback         "HLNcallbackEoMulti()"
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
        ?callback         "HLNcallbackEoMulti()"
        ?display          nil
        ?dontSave         nil
        ?editable         nil
        ?use              "(cdfgData->segments->value>1) && (cdfgData->smode->value==\"Binary-Weighted\" || cdfgData->smode->value==\"Inverse-Sine\")"
        ?description      nil
    )
    ;cdfCreateParam( cdfId
    ;    ?name             "ls0"
    ;    ?prompt           "Segment #0 Length [m]"
    ;    ?type             "string"
    ;    ?defValue         "100e-6"
    ;    ?storeDefault     "yes"
    ;    ?parseAsCEL       "yes"
    ;    ?parseAsNumber    "no"
    ;    ?callback         "HLNcallbackEoMulti()"
    ;    ?display          nil
    ;    ?dontSave         nil
    ;    ?editable         nil
    ;    ?use              nil
    ;    ?description      nil
    ;)
    cdfCreateParam( cdfId
        ?name             "gls"
        ?prompt           "Segments Gap [m]"
        ?type             "string"
        ?defValue         "10e-6"
        ?storeDefault     "yes"
        ?parseAsCEL       "yes"
        ?parseAsNumber    "no"
        ?callback         "HLNcallbackEoMulti()"
        ?display          nil
        ?dontSave         nil
        ?editable         nil
        ?use              "cdfgData->segments->value>1 || cdfgData->tuner->value"
        ?description      nil
    )

    cdfCreateParam( cdfId
        ?name             "tuner"
        ?prompt           "Tuner Presence"
        ?type             "boolean"
        ?defValue         nil
        ?storeDefault     "yes"
        ?callback         "HLNcallbackEoMulti()"
        ?display          nil
        ?dontSave         nil
        ?editable         nil
        ?use              nil
        ?description      nil
    )
    cdfCreateParam( cdfId
        ?name             "tlen"
        ?prompt           "Tuner Length [m]"
        ?type             "string"
        ?defValue         "100e-6"
        ?storeDefault     "yes"
        ?parseAsCEL       "yes"
        ?parseAsNumber    "no"
        ?callback         "HLNcallbackEoMulti()"
        ?display          nil
        ?dontSave         nil
        ?editable         nil
        ?use              "cdfgData->tuner->value"
        ?description      nil
    )


    cdfCreateParam( cdfId
        ?name             "emode"
        ?prompt           "Electrical Mode"
        ?type             "cyclic"
        ?choices          '("None" "Lumped" "Traveling")
        ?defValue         "Lumped"
        ?storeDefault     "yes"
        ?callback         nil
        ?display          "HPHcheckViewType(\"schematic\")"
        ?dontSave         nil
        ?editable         nil
        ?use              nil
        ?description      nil
    )

    cdfCreateParam( cdfId
        ?name             "ersub"
        ?prompt           "Substrate Resistance [Ohm]"
        ?type             "string"
        ?defValue         "1k"
        ?storeDefault     "yes"
        ?parseAsCEL       "yes"
        ?parseAsNumber    "no"
        ?callback         nil
        ?display          "HPHcheckViewType(\"schematic\")"
        ?dontSave         nil
        ?editable         nil
        ?use              "cdfgData->emode->value==\"Lumped\""
        ?description      nil
    )
    cdfCreateParam( cdfId
        ?name             "erslab"
        ?prompt           "Unit Resistance [Ohm*m/m]"
        ?type             "string"
        ?defValue         "0.1"
        ?storeDefault     "yes"
        ?parseAsCEL       "yes"
        ?parseAsNumber    "no"
        ?callback         nil
        ?display          "HPHcheckViewType(\"schematic\")"
        ?dontSave         nil
        ?editable         nil
        ?use              "cdfgData->emode->value==\"Lumped\""
        ?description      nil
    )
    cdfCreateParam( cdfId
        ?name             "echor"
        ?prompt           "Unit Horizontal Capacitance [F/m]"
        ?type             "string"
        ?defValue         "4e-15"
        ?storeDefault     "yes"
        ?parseAsCEL       "yes"
        ?parseAsNumber    "no"
        ?callback         nil
        ?display          "HPHcheckViewType(\"schematic\")"
        ?dontSave         nil
        ?editable         nil
        ?use              "cdfgData->emode->value==\"Lumped\""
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
        ?callback         nil
        ?display          "HPHcheckViewType(\"schematic\")"
        ?dontSave         nil
        ?editable         nil
        ?use              "cdfgData->emode->value==\"Lumped\""
        ?description      nil
    )

    cdfCreateParam( cdfId
        ?name             "eoslope"
        ?prompt           "EO Slope [1/V]"
        ?type             "string"
        ?defValue         "5e-4"
        ?storeDefault     "yes"
        ?parseAsCEL       "yes"
        ?parseAsNumber    "no"
        ?callback         "HLNcallbackEoMulti()"
        ?display          "HPHcheckViewType(\"schematic\")"
        ?dontSave         nil
        ?editable         nil
        ?use              nil
        ?description      nil
    )
    cdfCreateParam( cdfId
        ?name             "eolist"
        ?prompt           "EO Coefficients"
        ?type             "string"
        ?defValue         "5e4"
        ?storeDefault     "yes"
        ?callback         nil
        ?display          "nil"
        ?dontSave         nil
        ?editable         "nil"
        ?use              nil
        ?description      nil
    )
    cdfCreateParam( cdfId
        ?name             "eofreq"
        ?prompt           "EO Cut-off Frequency [Hz]"
        ?type             "string"
        ?defValue         "10k"
        ?storeDefault     "yes"
        ?parseAsCEL       "yes"
        ?parseAsNumber    "no"
        ?callback         nil
        ?display          "HPHcheckViewType(\"schematic\")"
        ?dontSave         nil
        ?editable         nil
        ?use              nil
        ?description      nil
    )


    cdfCreateParam( cdfId
        ?name             "umode"
        ?prompt           "Line Mode"
        ?type             "cyclic"
        ?choices          '("None" "Transfer" "Circuit")
        ?defValue         "Circuit"
        ?storeDefault     "yes"
        ?callback         nil
        ?display          "HPHcheckViewType(\"schematic\")"
        ?dontSave         nil
        ?editable         nil
        ?use              "cdfgData->emode->value==\"Traveling\""
        ?description      nil
    )
    cdfCreateParam( cdfId
        ?name             "ucount"
        ?prompt           "Line Units"
        ?type             "int"
        ?defValue         1
        ?storeDefault     "yes"
        ?callback         nil
        ?display          "HPHcheckViewType(\"schematic\")"
        ?dontSave         nil
        ?editable         nil
        ?use              "cdfgData->emode->value==\"Traveling\""
        ?description      nil
    )

    cdfCreateParam( cdfId
        ?name             "uref"
        ?prompt           "Line Reference"
        ?type             "cyclic"
        ?choices          '("Ideal" "Embedded")
        ?defValue         "Embedded"
        ?storeDefault     "yes"
        ?callback         nil
        ?display          "HPHcheckViewType(\"schematic\")"
        ?dontSave         nil
        ?editable         nil
        ?use              "cdfgData->emode->value==\"Traveling\""
        ?description      nil
    )
    cdfCreateParam( cdfId
        ?name             "ures"
        ?prompt           "Unit Line Resistance [Ohm]"
        ?type             "string"
        ?defValue         "0"
        ?storeDefault     "yes"
        ?parseAsCEL       "yes"
        ?parseAsNumber    "no"
        ?callback         nil
        ?display          "HPHcheckViewType(\"schematic\")"
        ?dontSave         nil
        ?editable         nil
        ?use              "cdfgData->emode->value==\"Traveling\" && cdfgData->umode->value==\"Circuit\""
        ?description      nil
    )
    cdfCreateParam( cdfId
        ?name             "ucnd"
        ?prompt           "Unit Line Conductivity [1/Ohm]"
        ?type             "string"
        ?defValue         "0"
        ?storeDefault     "yes"
        ?parseAsCEL       "yes"
        ?parseAsNumber    "no"
        ?callback         nil
        ?display          "HPHcheckViewType(\"schematic\")"
        ?dontSave         nil
        ?editable         nil
        ?use              "cdfgData->emode->value==\"Traveling\" && cdfgData->umode->value==\"Circuit\""
        ?description      nil
    )
    cdfCreateParam( cdfId
        ?name             "uind"
        ?prompt           "Unit Line Inductance [H]"
        ?type             "string"
        ?defValue         "5e-10"
        ?storeDefault     "yes"
        ?parseAsCEL       "yes"
        ?parseAsNumber    "no"
        ?callback         nil
        ?display          "HPHcheckViewType(\"schematic\")"
        ?dontSave         nil
        ?editable         nil
        ?use              "cdfgData->emode->value==\"Traveling\" && cdfgData->umode->value==\"Circuit\""
        ?description      nil
    )
    cdfCreateParam( cdfId
        ?name             "ucap"
        ?prompt           "Unit Line Capacitance [F]"
        ?type             "string"
        ?defValue         "2e-13"
        ?storeDefault     "yes"
        ?parseAsCEL       "yes"
        ?parseAsNumber    "no"
        ?callback         nil
        ?display          "HPHcheckViewType(\"schematic\")"
        ?dontSave         nil
        ?editable         nil
        ?use              "cdfgData->emode->value==\"Traveling\" && cdfgData->umode->value==\"Circuit\""
        ?description      nil
    )
    cdfCreateParam( cdfId
        ?name             "udmp"
        ?prompt           "Unit Dampening [Ohm]"
        ?type             "string"
        ?defValue         "1k"
        ?storeDefault     "yes"
        ?parseAsCEL       "yes"
        ?parseAsNumber    "no"
        ?callback         nil
        ?display          "HPHcheckViewType(\"schematic\")"
        ?dontSave         nil
        ?editable         nil
        ?use              "cdfgData->emode->value==\"Traveling\" && cdfgData->umode->value==\"Circuit\""
        ?description      nil
    )

    cdfCreateParam( cdfId
        ?name             "limped"
        ?prompt           "Line Impedance [Ohm]"
        ?type             "string"
        ?defValue         "50"
        ?storeDefault     "yes"
        ?parseAsCEL       "yes"
        ?parseAsNumber    "no"
        ?callback         nil
        ?display          "HPHcheckViewType(\"schematic\")"
        ?dontSave         nil
        ?editable         nil
        ?use              "cdfgData->emode->value==\"Traveling\" && cdfgData->umode->value==\"Transfer\""
        ?description      nil
    )
    cdfCreateParam( cdfId
        ?name             "lalpha"
        ?prompt           "Line Loss [Np/m]"
        ?type             "string"
        ?defValue         "100"
        ?storeDefault     "yes"
        ?parseAsCEL       "yes"
        ?parseAsNumber    "no"
        ?callback         nil
        ?display          "HPHcheckViewType(\"schematic\")"
        ?dontSave         nil
        ?editable         nil
        ?use              "cdfgData->emode->value==\"Traveling\" && cdfgData->umode->value==\"Transfer\""
        ?description      nil
    )
    cdfCreateParam( cdfId
        ?name             "ldelay"
        ?prompt           "Line Delay [s]"
        ?type             "string"
        ?defValue         "100e-12"
        ?storeDefault     "yes"
        ?parseAsCEL       "yes"
        ?parseAsNumber    "no"
        ?callback         nil
        ?display          "HPHcheckViewType(\"schematic\")"
        ?dontSave         nil
        ?editable         nil
        ?use              "cdfgData->emode->value==\"Traveling\" && cdfgData->umode->value==\"Transfer\""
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
        stringParameters  (pmode lmode dmode tmode tlist smode slist emode eolist umode uref)
        propMapping       nil
        termMapping       nil
        termOrder         nil
        componentName     "hln_eo_multi"
        instParameters    (wcount wcenter fsr ncenter nslope ecenter eslope phase loss lcoef dtime toffset tstep tslope branches length gww signals active we gee share connE escE segments bits wesc gce tuner tlen ersub erslab echor ecver eofreq ucount ures uind ucap ucnd udmp limped lalpha ldelay)
        otherParameters   nil
        netlistProcedure  HLNnetlistEoMulti
    )


    ; ==================================================
    ; "Interpreted Labels" tab
    ; --------------------------------------------------

    cdfId->instNameType            = "schematic"
    cdfId->instDisplayMode         = "instName"
    cdfId->termDisplayMode         = "none"
    cdfId->paramEvaluate           = "nil t t t nil"
    cdfId->paramDisplayMode        = "parameter"
    cdfId->paramLabelSet           = "length branches wcount"


    ; ==================================================
    ; "Other Settings" tab
    ; --------------------------------------------------

    cdfId->formInitProc            = "HLNcallbackEoMulti"
    cdfId->doneProc                = ""
    cdfId->buttonFieldWidth        = 340
    cdfId->fieldHeight             = 35
    cdfId->fieldWidth              = 360
    cdfId->promptWidth             = 175


    cdfSaveCDF( cdfId )
)
