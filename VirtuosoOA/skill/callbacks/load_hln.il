/* ********************************************************************************
Organization     : Nano-Design Group, Harvard University
Address          : 150 Western Avenue, Allston, MA 02140, USA

File             : load_hln.il
Version          : 1.0.0, Mon Apr 28 2025
Description      : Loads callback procedures for HPH library

Technology       : HPH (Harvard Photonics)
Library          : HLN (Harvard Lithium Niobate)

Created by       : Georgios Kyriazidis, gkyriazidis@g.haravard.edu
Last Modified by : Georgios Kyriazidis, gkyriazidis@g.haravard.edu

Changelog
    - v1.0.0: Initial release
******************************************************************************* */


let( ( libPath )
    libPath = strcat("/" buildString(reverse(cdr(reverse(parseString( simplifyFilename(get_filename(piport)) "/" )))) "/"))

    load(strcat(libPath "/load_wdm.il"))
    load(strcat(libPath "/hln/eo_multi.il"))
)
