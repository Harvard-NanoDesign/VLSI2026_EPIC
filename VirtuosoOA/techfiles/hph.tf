/* ********************************************************************************
Organization     : Nano-Design Group, Harvard University
Address          : 150 Western Avenue, Allston, MA 02140, USA

File             : hph.tf
Version          : 0.1.0, Wed Mar 26 2025
Description      : Technology definition file

Process          : HPH (Harvard Photonics)
EDA Tool         : Siemens Calibre

Created by       : Georgios Kyriazidis, gkyriazidis@g.haravard.edu
Last Modified by : Georgios Kyriazidis, gkyriazidis@g.haravard.edu

Changelog
    - v0.1.0: Initial release
******************************************************************************* */


; -- Controls
controls(
  techVersion("1.0")

  techParams(
  ) ;techParams

  viewTypeUnits(
   ;( viewType          userUnit   dbuperuu )
   ;( --------          --------   -------- )
    ( maskLayout        "micron"       1000 )
    ( schematic         "inch"         160  )
    ( schematicSymbol   "inch"         160  )
    ( netlist           "inch"         160  )
    ( hierDesign        "_def_"        1000 )
 ) ;viewTypeUnits

  mfgGridResolution(
    ( 0.001000 )
  ) ;mfgGridResolution

  refTechLibs(
  ) ;refTechLibs

  processFamily(
  ) ;processFamily

  distanceMeasure(
  ) ;distanceMeasure

  processNode()
) ;controls


; -- Layer Definition
layerDefinitions(


  techPurposes(
   ;( PurposeName       Purpose#   Abbreviation )
   ;( -----------       --------   ------------ )
  ; User-Defined Purposes:
    ( text              3          txt          )
    ( verification      5          ver          )
    ( blocktext         2060       btx          )
    ( alignmark         2061       alm          )
    ( waveguide         2070       wg           )
    ( ring              2071       rng          )
    ( grating_coupler   2072       grc          )
    ( efield            2080       efd          )
    ( metal             2091       mtl          )
    ; ( pad             2081       pad          )
    ( heater            2082       htr          )
    ;
    ( seal              2001                    )
    ( core              2002                    )
    ( frame             2003                    )
    ( waffleDrop        2004                    )
    ( standardc         2005                    )
    ( moduleCut         2010                    )
    ( dieCut            2011                    )
    ( frameRect         2012                    )
    ( cut               2015                    )
    ( res               2016                    )
    ( short             2019                    )
    ( mask              2020                    )
    ( deadZon           2050                    )
    ( critCorner        2051                    )
    ( critSid           2052                    )
    ( etest             2101                    )
    ( port              2102       pt          ) ; maybe change these later, for stream in from lumerical
    ( port_keepout      2103       pk          ) ; maybe change these later, for stream in from lumerical
  ; System-Reserved Purposes:
  ) ;techPurposes


  techLayers(
   ;( LayerName         Layer#     Abbreviation )
   ;( ---------         ------     ------------ )
  ; User-Defined Layers:
    ( ph_active         2010       ph_ae        )
    ( ph_wg1            2021       ph_w1        )
    ( ph_cross1         2022       ph_c1        )
    ( ph_wg2            2023       ph_w2        )
    ( ph_pol            2024       ph_pl        )
    ( ph_met1           2011       ph_m1        )
    ( ph_via1           2012       ph_v1        )
    ( ph_met2           2013       ph_m2        )
  ; System-Reserved Layers: (hover over stipple in layout editor to see layer number)
    ; 192 - 
    ; 193 - 
    ; 194 - 
    ; 195 - 
    ; 196 - 
    ; 197 - 
    ; 198 - 
    ; 199 - 
    ; 200 - Unrouted
    ; 201 - Row
    ; 202 - Group
    ; 203 - Cannotoccupy
    ; 204 - Canplace
    ; 205 - hardFence
    ; 206 - softFence
    ; 207 - y0
    ; 208 - y1
    ; 209 - y2
    ; 210 - y3
    ; 211 - y4
    ; 212 - y5
    ; 213 - y6
    ; 214 - y7
    ; 215 - y8
    ; 216 - y9
    ; 217 - designFlow
    ; 218 - stretch
    ; 219 - edgeLayer
    ; 220 - changedLayer
    ; 221 - unset
    ; 222 - unknown
    ; 223 - spike
    ; 224 - hiz
    ; 225 - resist
    ; 226 - drive
    ; 227 - supply
    ; 228 - wire
    ; 229 - pin
    ; 230 - text
    ; 231 - device
    ; 232 - border
    ; 233 - snap
    ; 234 - align
    ; 235 - prBoundary
    ; 236 - instance
    ; 237 - annotate
    ; 238 - marker
    ; 239 - select
    ; 240 - 
    ; 241 - 
    ; 242 - 
    ; 243 - 
    ; 244 - 
    ; 245 - 
    ; 246 - 
    ; 247 - 
    ; 248- 
    ; 249 - 
    ; 250 - 
    ; 251 - grid
    ; 252 - 
    ; 253 - hilite
    ; 254 - boundary
  ) ;techLayers


  techLayerPurposePriorities(
   ; layers are ordered from lowest to highest priority
   ;( LayerName    Purpose    )
   ;( ---------    -------    )
  ;
    ( text         drawing    )
    ( text         label      )
    ( prBoundary   drawing    )
    ( prBoundary   boundary   )
    ( prBoundary   label      )
  ;
  ; Photonics
    ( ph_active    drawing           )
    ( ph_active    waveguide         )
    ( ph_active    ring              )
    ( ph_active    grating_coupler   )
    ( ph_active    mask              )
    ;
    ( ph_wg1       drawing           )
    ( ph_wg1       track             )
    ( ph_wg1       grid              )
    ( ph_wg1       blockage          )
    ( ph_wg1       boundary          )
    ( ph_wg1       verification      )
    ( ph_wg1       ring              )
    ( ph_wg1       grating_coupler   )
    ( ph_wg1       alignmark         )
    ( ph_wg1       pin               )
    ( ph_wg1       net               )
    ( ph_wg1       text              )
    ( ph_wg1       mask              )
  ;
    ( ph_cross1    drawing           )
    ( ph_cross1    grid              )
    ( ph_cross1    blockage          )
    ( ph_cross1    boundary          )
    ( ph_cross1    pin               )
    ( ph_cross1    net               )
    ( ph_cross1    mask              )
  ;
    ( ph_wg2       drawing           )
    ( ph_wg2       track             )
    ( ph_wg2       grid              )
    ( ph_wg2       blockage          )
    ( ph_wg2       boundary          )
    ( ph_wg2       verification      )
    ( ph_wg2       pin               )
    ( ph_wg2       net               )
    ( ph_wg2       text              )
    ( ph_wg2       mask              )
  ;
    ( ph_pol       drawing           )
    ( ph_pol       metal             )
    ( ph_pol       efield            )
    ( ph_pol       alignmark         )
  ;
    ( ph_met1      drawing           )
    ( ph_met1      track             )
    ( ph_met1      grid              )
    ( ph_met1      blockage          )
    ( ph_met1      boundary          )
    ( ph_met1      verification      )
    ( ph_met1      efield            )
    ( ph_met1      heater            )
    ( ph_met1      alignmark         )
    ( ph_met1      pin               )
    ( ph_met1      net               )
    ( ph_met1      text              )
    ( ph_met1      mask              )
  ;
    ( ph_via1      drawing           )
    ( ph_via1      grid              )
    ( ph_via1      blockage          )
    ( ph_via1      boundary          )
    ( ph_via1      pin               )
    ( ph_via1      net               )
    ( ph_via1      mask              )
  ;
    ( ph_met2      drawing           )
    ( ph_met2      track             )
    ( ph_met2      grid              )
    ( ph_met2      blockage          )
    ( ph_met2      boundary          )
    ( ph_met2      verification      )
    ( ph_met2      alignmark         )
    ( ph_met2      pin               )
    ( ph_met2      net               )
    ( ph_met2      text              )
    ( ph_met2      mask              )
  ) ;techLayerPurposePriorities


  techDisplays(
   ;( LayerName    Purpose           Packet          Vis Sel Con2ChgLy DrgEnbl Valid )
   ;( ---------    -------           ------          --- --- --------- ------- ----- )
   ; Miscellaneous
    ( text         drawing           text            t t t t t )
    ( text         label             text            t t t t t )
    ( prBoundary   drawing           prBoundary      t t t t t )
    ( prBoundary   boundary          prBoundaryBnd   t nil t t nil )
    ( prBoundary   label             prBoundaryLbl   t t t t nil )
  ;
  ; Photonics
    ( ph_active    drawing           met2            t t t t t )
    ( ph_active    waveguide         ph_we           t t t t t )
    ( ph_active    ring              ph_rg           t t t t t )
    ( ph_active    grating_coupler   ph_gr           t t t t t )
    ( ph_active    mask              met2            t t t t t )
  ;
    ( ph_wg1       drawing           wg1             t t t t t )
    ( ph_wg1       track             wg1trk          nil nil t t nil )
    ( ph_wg1       grid              wg1grd          t nil nil nil nil )
    ( ph_wg1       blockage          wg1blk          t nil t t nil )
    ( ph_wg1       boundary          wg1bnd          t t nil t t )
    ( ph_wg1       verification      wg1ver          t t t t t )
    ( ph_wg1       ring              wg1rng          t t t t t )
    ( ph_wg1       grating_coupler   wg1grc          t t t t t )
    ( ph_wg1       alignmark         wg1alm          t t t t t )
    ( ph_wg1       pin               wg1pin          t t t t t )
    ( ph_wg1       net               wg1net          t t t t nil )
    ( ph_wg1       text              wg1txt          t t t t t )
    ( ph_wg1       mask              wg1msk          t nil t t nil )
  ;
    ( ph_cross1    drawing           crs1            t t t t t )
    ( ph_cross1    grid              crs1grd         t nil nil nil nil )
    ( ph_cross1    blockage          crs1blk         t nil t t nil )
    ( ph_cross1    boundary          crs1bnd         t t nil t t )
    ( ph_cross1    pin               crs1pin         t t t t t )
    ( ph_cross1    net               crs1net         t t t t nil )
    ( ph_cross1    mask              crs1msk         t nil t t nil )
  ;
    ( ph_wg2       drawing           wg2             t t t t t )
    ( ph_wg2       track             wg2trk          nil nil t t nil )
    ( ph_wg2       grid              wg2grd          t nil nil nil nil )
    ( ph_wg2       blockage          wg2blk          t nil t t nil )
    ( ph_wg2       boundary          wg2bnd          t t nil t t )
    ( ph_wg2       verification      wg2ver          t t t t t )
    ( ph_wg2       pin               wg2pin          t t t t t )
    ( ph_wg2       net               wg2net          t t t t nil )
    ( ph_wg2       text              wg2txt          t t t t t )
    ( ph_wg2       mask              wg2msk          t nil t t nil )
  ;
    ( ph_pol       drawing           pol             t t t t t )
    ( ph_pol       metal             polmtl          t t t t t )
    ( ph_pol       efield            polefg          t t t t t )
    ( ph_pol       alignmark         polalm          t t t t t )
  ;
    ( ph_met1      drawing           met1            t t t t t )
    ( ph_met1      track             met1trk         nil nil t t nil )
    ( ph_met1      grid              met1grd         t nil nil nil nil )
    ( ph_met1      blockage          met1blk         t nil t t nil )
    ( ph_met1      boundary          met1bnd         t t nil t t )
    ( ph_met1      verification      met1ver         t t t t t )
    ( ph_met1      efield            met1efg         t t t t t )
    ( ph_met1      heater            met1htr         t t t t t )
    ( ph_met1      alignmark         met1alm         t t t t t )
    ( ph_met1      pin               met1pin         t t t t t )
    ( ph_met1      net               met1net         t t t t nil )
    ( ph_met1      text              met1txt         t t t t t )
    ( ph_met1      mask              met1msk         t nil t t nil )
  ;
    ( ph_via1      drawing           via1            t t t t t )
    ( ph_via1      grid              via1grd         t nil nil nil nil )
    ( ph_via1      blockage          via1blk         t nil t t nil )
    ( ph_via1      boundary          via1bnd         t t nil t t )
    ( ph_via1      pin               via1pin         t t t t t )
    ( ph_via1      net               via1net         t t t t nil )
    ( ph_via1      mask              via1msk         t nil t t nil )
  ;
    ( ph_met2      drawing           met2            t t t t t )
    ( ph_met2      track             met2trk         nil nil t t nil )
    ( ph_met2      grid              met2grd         t nil nil nil nil )
    ( ph_met2      blockage          met2blk         t nil t t nil )
    ( ph_met2      boundary          met2bnd         t t nil t t )
    ( ph_met2      verification      met2ver         t t t t t )
    ( ph_met2      alignmark         met2alm         t t t t t )
    ( ph_met2      pin               met2pin         t t t t t )
    ( ph_met2      net               met2pin         t t t t t )
    ( ph_met2      text              met2net         t t t t nil )
    ( ph_met2      mask              met2msk         t nil t t nil )
  ) ;techDisplays

  techLayerProperties(
   ;( PropName   Layer1  [ Layer2 ]   PropValue )
   ;( --------   ------  ----------   --------- )
  ) ;techLayerProperties

  techDerivedLayers(
   ;( DerivedLayerName   #        composition )
   ;( ----------------   ------   ----------- )
  ) ;techDerivedLayers

) ;layerDefinitions


; -- Layer Rules
layerRules(

  equivalentLayers(
   ;( list of layers )
   ;( -------------- )
  ) ;equivalentLayers

  functions(
   ;( layer       function        [mask#] )
   ;( -----       --------        ------- )
  ;
    ( ph_active   "poly"          1       ) ; funciton:"waveguide" not allowed with current license
    ( ph_wg1      "metal"         2       ) ; to allow routing
    ( ph_cross1   "cut"           3       )
    ( ph_wg2      "metal"         4       ) ; to allow routing
    ( ph_pol      "pimplant"      5       ) ; the closest I could find
    ( ph_met1     "metal"         6       )
    ( ph_via1     "cut"           7       )
    ( ph_met2     "metal"         8       )
  ) ;functions

  mfgResolutions(
   ;( layer   mfgResolution )
   ;( -----   ------------- )
  ) ;mfgResolutions

  routingDirections(
   ;( layer     direction    )
   ;( -----     ---------    )
  ;
    ( ph_wg1    "horizontal" )
    ( ph_wg2    "vertical"   )
    ( ph_met1   "horizontal" )
    ( ph_met2   "vertical"   )
  ) ;routingDirections

  incompatibleLayers(
   ;( layer   incompatibleLayers )
   ;( -----   ------------------ )
  ) ;incompatibleLayers

  labelLayers(
   ;( textLayer   layers )
   ;( ---------   ------ )
  ) ;labelLayers

  stampLabelLayers(
   ;( textLayer   layers )
   ;( ---------   ------ )
  ) ;stampLabelLayers

  backsideLayers(
   ; layerName1 layerName2 ... 
   ; -------------------------- 
  ) ;backsideLayers

  currentDensity(
   ;( rule   layer1   layer2   value )
   ;( ----   ------   ------   ----- )
  ) ;currentDensity

  currentDensityTables(
   ;( rule                 layer1    
   ;  ( ( index1Definitions [index2Definitions] ) [defaultValue] )
   ;  (table)
   ;)
   ;( ----------------------------------------------------------------------)
  ) ;currentDensityTables

  cutClasses(
   ;( layerName )
   ;  ( (cutClassName   (width length)) )
   ;  ( ------------------------------- )
  ) ;cutClasses

) ;layerRules


; -- Via Definitions
viaDefs(

  standardViaDefs(
   ;( viaDefName layer1 layer2 (cutLayer cutWidth cutHeight [resistancePerCut])
   ;   (cutRows cutCol (cutSpace) [(l_cutPattern)])
   ;   (layer1Enc) (layer2Enc) (layer1Offset) (layer2Offset) (origOffset)
   ;   [implant1 (implant1Enc) [implant2 (implant2Enc) [well/substrate]]])
   ;( -------------------------------------------------------------------------- )
    ; Photonics
    ( ph_wg1_TO_ph_wg2    ph_wg1   ph_wg2   ("ph_cross1" 1.000 1.000)
      (1 1 (1.000 1.000))
      (0.0 0.0)	(0.0 0.0)	(0.0 0.0)	(0.0 0.0)	(0.0 0.0)
    )
    ( ph_met1_TO_ph_met2  ph_met1  ph_met2  ("ph_via1" 1.000 1.000)
      (1 1 (1.000 1.000))
      (0.500 0.500)	(0.500 0.500)	(0.0 0.0)	(0.0 0.0)	(0.0 0.0)
    )
  ) ;standardViaDefs

  customViaDefs(
     ;( viaDefName libName cellName viewName layer1 layer2 resistancePerCut)
     ;( ---------- ------- -------- -------- ------ ------ ----------------)
  ) ;customViaDefs

  cdsGenViaDefs(
  ) ;cdsGenViaDefs

  standardViaVariants(
   ;( viaVariantName viaDefName (cutLayer cutWidth cutHeight) 
   ;   (cutRows cutCol (cutSpace))
   ;   (layer1Enc) (layer2Enc) (layer1Offset) (layer2Offset) (origOffset)
   ;   (implant1Enc) (implant2Enc) (cut_pattern) )
   ;( -------------------------------------------------------------------------- ) 
  ) ;standardViaVariants

  customViaVariants(
   ;(viaVariantName viaDefName (paramName paramValue) ... )
   ;( --------------------------------------------------- )
  ) ;customViaVariants

) ;viaDefs


; -- Constraint Groups
constraintGroups(

  ;( group  [override] )
  ;( -----  ---------- )
  ( "LEFDefaultRouteSpec" nil
    interconnect(
      ( validLayers (ph_wg1 ph_wg2 ph_met1 ph_met2 ) )
      ( validVias   (ph_wg1_TO_ph_wg2 ph_met1_TO_ph_met2 ) )
    ) ;interconnect
  ) ;LEFDefaultRouteSpec

 ;( group  [override]  [definition]  [operator] )
 ;( -----  ----------  ------------  ---------- )
  ( "virtuosoDefaultExtractorSetup"	nil
    interconnect(
      ( validLayers  ( ( ph_wg1 drawing) ph_cross1  ( ph_wg2 drawing) ( ph_met1 drawing) ph_via1 ( ph_met2 drawing)  ) )
    ) ;interconnect
  ) ;virtuosoDefaultExtractorSetup

 ;( group  [override]  [definition]  [operator] )
 ;( -----  ----------  ------------  ---------- )
  ( "virtuosoDefaultSetup" nil
    interconnect(
      ( validLayers  (ph_wg1 ph_wg2 ph_met1 ph_met2 ) )
      ( validVias    (ph_wg1_TO_ph_wg2 ph_met1_TO_ph_met2 ) )
    ) ;interconnect
  ) ;virtuosoDefaultSetup

 ;( group	[override]	[definition]	[operator] )
 ;( -----	----------	------------	---------- )
  ( "foundry"	nil
    interconnect(
      ( validLayers  (ph_wg1 ph_wg2 ph_met1  ph_met2  ) )
      ( validVias    (ph_wg1_TO_ph_wg2 ph_met1_TO_ph_met2  ) )
    ) ;interconnect
  ; each routing layer with maskNumber must have routingGrids entry for Cadence abstract
    routingGrids(
      ( verticalPitch              "ph_wg1"     0.100 )
      ( horizontalPitch            "ph_wg1"     0.100 )
      ( verticalOffset             "ph_wg1"     0.000 )
      ( horizontalOffset           "ph_wg1"     0.000 )
    ;
      ( verticalPitch              "ph_wg2"     0.100 )
      ( horizontalPitch            "ph_wg2"     0.100 )
      ( verticalOffset             "ph_wg2"     0.000 )
      ( horizontalOffset           "ph_wg2"     0.000 )
    ;
      ( verticalPitch              "ph_met1"    0.100 )
      ( horizontalPitch            "ph_met1"    0.100 )
      ( verticalOffset             "ph_met1"    0.000 )
      ( horizontalOffset           "ph_met1"    0.000 )
    ;
      ( verticalPitch              "ph_met2"    0.100 )
      ( horizontalPitch            "ph_met2"    0.100 )
      ( verticalOffset             "ph_met2"    0.000 )
      ( horizontalOffset           "ph_met2"    0.000 )
    ) ;routingGrids
  ;
    spacings(
      ( minWidth                   "ph_wg1"     0.100 )
      ( minSpacing                 "ph_wg1"     0.100 )
      ( minArea                    "ph_wg1"     0.010 )
    ;
      ( minWidth                   "ph_wg2"     0.100 )
      ( minSpacing                 "ph_wg2"     0.100 )
      ( minArea                    "ph_wg2"     0.010 )
    ;
      ( minWidth                   "ph_cross1"	 0.500 )
      ( minSpacing                 "ph_cross1"  0.500 )
    ;
      ( minWidth                   "ph_met1"    0.500 )
      ( minSpacing                 "ph_met1"    0.500 )
      ( minArea                    "ph_met1"    0.250 )
    ;
      ( minWidth                   "ph_met2"    0.500 )
      ( minSpacing                 "ph_met2"    0.500 )
      ( minArea                    "ph_met2"    0.250 )
    ;
      ( minWidth                   "ph_via1"	   2.000 )
      ( minSpacing                 "ph_via1"    2.000 )
  ;
;      ( defaultWidth               "ph_wg1" 	   1.000 )
;      ( defaultWidth               "ph_wg2" 	   1.000 )
;      ( defaultWidth               "ph_cross1"  1.000 )
;      ( defaultWidth               "ph_met1" 	 5.000 )
;      ( defaultWidth               "ph_met2" 	 5.000 )
;      ( defaultWidth               "ph_via1" 	 5.000 )
    ) ;spacings

    orderedSpacings(
      ( minExtensionDistance       "ph_wg1"   "ph_cross1" 0.000 )
      ( minExtensionDistance       "ph_wg2"   "ph_cross1" 0.000 )
      ( minExtensionDistance       "ph_met1"  "ph_via1"   0.500 )
      ( minExtensionDistance       "ph_met2"  "ph_via1"   0.500 )
    ) ;orderedSpacings

;    electrical(
;     ;( constraint   layer1   [layer2]   value )
;     ;( ----------   ------   --------   ----- )
;      ( currentden                 "ph_met1"  0.000392 )
;      ( currentden                 "ph_met2"  0.000392 )
;    ) ;electrical

  ) ;foundry
) ;constraintGroups


; -- Devices
devices(
  tcCreateCDSDeviceClass()
  ; no cdsVia devices
  ; no cdsMos devices
  ; no cdsResistor devices
  ; no ruleContact devices


  multipartPathTemplates(
   ;( name [masterPath] [offsetSubpaths] [encSubPaths] [subRects] )
   ;( ----------------------------------------------------------- )
  ) ;multipartPathTemplates
) ;devices


; -- LE Rules
leRules(

  leLswLayers(
   ;( layer  purpose )
   ;( -----  ------- )
  ) ;leLswLayers

) ;leRules


; -- Site Rules
siteDefs(

  scalarSiteDefs(
   ;( siteDefName   type width  height  symInX symInY symInR90 )
   ;( -----------   ---- -----  ------  ------ ------ -------- )
  ) ;scalarSiteDefs

  arraySiteDefs(
   ;( name	type
   ;  ((siteDefName  dx dy  orientation) ... )
   ;  [symX] [symY] [symR90] )
  ) ;arraySiteDefs

) ;siteDefs


; -- Via Specs
viaSpecs(
  ;(layer1  layer2  (viaDefName ...)
  ;   [(        
  ;      ( layer1MinWidth layer1MaxWidth layer2MinWidth layer2MaxWidth (viaDefName ...) )
  ;      ...
  ;   )])
  ;( ------------------------------------------------------------------------------------ )
) ;viaSpecs
