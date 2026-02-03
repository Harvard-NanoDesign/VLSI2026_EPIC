/* ********************************************************************************
Organization     : Nano-Design Group, Harvard University
Address          : 150 Western Avenue, Allston, MA 02140, USA

File             : load_wdm.il
Version          : 1.0.0, Wed Mar 26 2025
Description      : Loads CDF profiles for WDM library

Technology       : HPH (Harvard Photonics)
Library          : WDM (Wavelength-Domain Multiplexing)

Created by       : Georgios Kyriazidis, gkyriazidis@g.haravard.edu
Last Modified by : John Davis, johndavis@g.harvard.edu

Changelog
    - v1.0.0: Initial release
******************************************************************************* */


let( ( libPath )
    libPath = strcat("/" buildString(reverse(cdr(reverse(parseString( simplifyFilename(get_filename(piport)) "/" )))) "/"))

    load(strcat(libPath "/wdm/waveguide.il"))
    load(strcat(libPath "/wdm/y_junction.il"))
    load(strcat(libPath "/wdm/eo_multi.il"))
    load(strcat(libPath "/wdm/mzi_multi.il"))
    load(strcat(libPath "/wdm/d_coupler.il"))
    load(strcat(libPath "/wdm/grating_coupler.il"))
    load(strcat(libPath "/wdm/bend_euler.il"))
    load(strcat(libPath "/wdm/mrr.il"))
    load(strcat(libPath "/wdm/multimode_waveguide.il"))
)
