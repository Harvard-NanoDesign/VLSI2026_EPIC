/* ********************************************************************************
Organization     : Nano-Design Group, Harvard University
Address          : 150 Western Avenue, Allston, MA 02140, USA

File             : load_hsp.il
Version          : 1.0.0, Wed Mar 26 2025
Description      : Loads callback procedures for HSP library

Technology       : HPH (Harvard Photonics)
Library          : HSP (Harvard Silicon Photonics)

Created by       : Georgios Kyriazidis, gkyriazidis@g.haravard.edu
Last Modified by : Georgios Kyriazidis, gkyriazidis@g.haravard.edu

Changelog
    - v1.0.0: Initial release
******************************************************************************* */


let( ( libPath )
    libPath = strcat("/" buildString(reverse(cdr(reverse(parseString( simplifyFilename(get_filename(piport)) "/" )))) "/"))

    load(strcat(libPath "/load_wdm.il"))
    load(strcat(libPath "/hsp/eo_multi.il"))
)
