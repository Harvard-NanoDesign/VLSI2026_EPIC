/* ********************************************************************************
Organization     : Nano-Design Group, Harvard University
Address          : 150 Western Avenue, Allston, MA 02140, USA

File             : load_wdm.il
Version          : 0.1.0, Wed Mar 26 2025
Description      : Loads callback procedures for WDM library

Technology       : HPH (Harvard Photonics)
Library          : WDM (Wavelength-Domain Multiplexing)

Created by       : Georgios Kyriazidis, gkyriazidis@g.haravard.edu
Last Modified by : Georgios Kyriazidis, gkyriazidis@g.haravard.edu

Changelog
    - v0.1.0: Initial release
******************************************************************************* */


let( ( libPath )
    libPath = strcat("/" buildString(reverse(cdr(reverse(parseString( simplifyFilename(get_filename(piport)) "/" )))) "/"))

    ; Math Utilities
    ;load(strcat(getShellEnvVar("FDK_HOME") "/VirtuosoOA/skill/layouts/wdm_math_utils.il"))

    ; Geometry Utilities
    ;load(strcat(getShellEnvVar("FDK_HOME") "/VirtuosoOA/skill/layouts/wdm_geometry_utils.il"))
    ;load(strcat(getShellEnvVar("FDK_HOME") "/VirtuosoOA/skill/layouts/wdm_pin_functions.il"))

    ; Cell Callbacks
    load(strcat(libPath "/wdm/waveguide.il"))
    load(strcat(libPath "/wdm/bends.il"))
    load(strcat(libPath "/wdm/y_junction.il"))
    load(strcat(libPath "/wdm/eo_multi.il"))
    load(strcat(libPath "/wdm/mzi_multi.il"))
    load(strcat(libPath "/wdm/d_coupler.il"))
    load(strcat(libPath "/wdm/grating_coupler.il"))
    load(strcat(libPath "/wdm/mrr.il"))
    load(strcat(libPath "/wdm/nldc.il"))
    load(strcat(libPath "/wdm/multimode_waveguide.il"))
)
