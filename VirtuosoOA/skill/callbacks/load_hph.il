/* ********************************************************************************
Organization     : Nano-Design Group, Harvard University
Address          : 150 Western Avenue, Allston, MA 02140, USA

File             : load_hph.il
Version          : 1.0.0, Wed Mar 26 2025
Description      : Loads callback procedures for HPH library

Technology       : HPH (Harvard Photonics)
Library          : HPH (Technology Library)

Created by       : Georgios Kyriazidis, gkyriazidis@g.haravard.edu
Last Modified by : John Davis, johndavis@g.haravard.edu

Changelog
    - v1.0.0: Initial release
******************************************************************************* */


let( ( libPath )
    libPath = strcat("/" buildString(reverse(cdr(reverse(parseString( simplifyFilename(get_filename(piport)) "/" )))) "/"))

    load(strcat(libPath "/utils.il"))

    load(strcat(libPath "/hph/amplifier.il"))
    load(strcat(libPath "/hph/attenuator.il"))
    load(strcat(libPath "/hph/cart2pol.il"))
    load(strcat(libPath "/hph/delayer.il"))
    load(strcat(libPath "/hph/joiner.il"))
    load(strcat(libPath "/hph/phase_shifter.il"))
    load(strcat(libPath "/hph/resonator.il"))
    load(strcat(libPath "/hph/laser.il"))
    load(strcat(libPath "/hph/photodiode.il"))
    load(strcat(libPath "/hph/vcsel.il"))
    load(strcat(libPath "/hph/mat2x2.il"))
    load(strcat(libPath "/hph/mat_mxn.il"))
)
